FROM node:26.15.0-alpine@sha256:86e5f875d14818ce8131f24a3e8936c20694140045b8f03b645e60534852424e

RUN apk update && apk upgrade --no-cache

ARG IMAGE_VERSION=0.1.2
ARG VCS_REF=unknown
LABEL org.opencontainers.image.version="${IMAGE_VERSION}" \
      org.opencontainers.image.revision="${VCS_REF}" \
      org.opencontainers.image.source="https://github.com/tinywind/webfile-scraper"

WORKDIR /usr/src/app
COPY scheduler.js scrap.js log-value.js ./
CMD ["node", "scheduler.js", "/config.json"]
