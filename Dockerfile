FROM debian:bookworm

RUN dpkg --add-architecture i386 && \
    apt-get update && apt-get install -y \
    build-essential curl file git make zip \
    gcc-multilib libc6-dev-i386 \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash builder \
    && echo 'builder ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

USER builder
WORKDIR /home/builder

RUN curl -L https://github.com/koreader/koxtoolchain/releases/download/2025.05/kindle.tar.gz \
    | tar -xz -C /home/builder

ENV PATH="/home/builder/x-tools/arm-kindle-linux-gnueabi/bin:${PATH}"

WORKDIR /build
