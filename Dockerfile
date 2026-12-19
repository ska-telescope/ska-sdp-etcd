ARG BASE_IMAGE_VERSION=1.2.0

FROM artefact.skao.int/ska-build-python-ubuntu26:${BASE_IMAGE_VERSION} AS build

ARG DOWNLOAD_URL=https://github.com/etcd-io/etcd/releases/download
ARG ETCD_VERSION=3.7.5
ARG TARGETARCH

WORKDIR /build

RUN curl -L ${DOWNLOAD_URL}/v${ETCD_VERSION}/etcd-v${ETCD_VERSION}-linux-${TARGETARCH}.tar.gz | tar -zxvf - --strip-components 1

FROM busybox:1.38

COPY --from=build /build/etcd* /usr/bin/

EXPOSE 2379 2380
