From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: add binaryTarball derivation
Date: Fri, 07 Dec 2018 14:40:05 +0000
Message-ID: <51626.c445252257@nixpkgs.nixlore.dev>
In-Reply-To: <51626@nixpkgs.nixlore.dev>
References: <51626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51626#issuecomment-445252257
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately there is a problem with the cross-compiling: some packages have binaries for the host platform.

Packages of the tarball with **host** platform binaries:
```
$ find nix-2.1.3-armv7a-linux -type f -executable -exec file {} \; | grep x86-64, >x86-64.list
$ <x86-64.list sed -ne 's:^[^/]*/store/[^/-]*-\([^/]*\)/.*:\1:p' | sort -u
armv7a-unknown-linux-gnueabihf-binutils-2.30
armv7a-unknown-linux-gnueabihf-stage-final-gcc-debug-7.3.0
armv7a-unknown-linux-gnueabihf-stage-final-gcc-debug-7.3.0-lib
armv7a-unknown-linux-gnueabihf-stage-static-gcc-debug-7.3.0
armv7a-unknown-linux-gnueabihf-stage-static-gcc-debug-7.3.0-lib
bash-4.4-p23
bzip2-1.0.6.0.1
bzip2-1.0.6.0.1-bin
coreutils-8.29
expand-response-params
gcc-7.3.0
gcc-7.3.0-lib
glibc-2.27
glibc-2.27-bin
gmp-6.1.2
gnutar-1.30
gzip-1.9
isl-0.17.1
libmpc-1.1.0
mpfr-4.0.1
xz-5.2.4
xz-5.2.4-bin
zlib-1.2.11
```
Packages of the tarball with **target** platform binaries:
```
$ find nix-2.1.3-armv7a-linux -type f -executable -exec file {} \; | grep ARM, >arm.list
$ <arm.list sed -ne 's:^[^/]*/store/[^/-]*-\([^/]*\)/.*:\1:p' | sort -u 
armv7a-unknown-linux-gnueabihf-stage-final-gcc-debug-7.3.0
boehm-gc-7.6.6-armv7a-unknown-linux-gnueabihf
busybox-1.29.3-armv7a-unknown-linux-gnueabihf
bzip2-1.0.6.0.1-armv7a-unknown-linux-gnueabihf
curl-7.59.0-armv7a-unknown-linux-gnueabihf
curl-7.62.0-armv7a-unknown-linux-gnueabihf
glibc-2.27-armv7a-unknown-linux-gnueabihf
glibc-2.27-armv7a-unknown-linux-gnueabihf-bin
keyutils-1.5.10-armv7a-unknown-linux-gnueabihf-lib
libseccomp-2.3.3-armv7a-unknown-linux-gnueabihf-lib
libsodium-1.0.16-armv7a-unknown-linux-gnueabihf
libssh2-1.8.0-armv7a-unknown-linux-gnueabihf
nghttp2-1.32.0-armv7a-unknown-linux-gnueabihf-lib
nix-2.1.3-armv7a-unknown-linux-gnueabihf
openssl-1.0.2p-armv7a-unknown-linux-gnueabihf
sqlite-3.24.0-armv7a-unknown-linux-gnueabihf
xz-5.2.4-armv7a-unknown-linux-gnueabihf
zlib-1.2.11-armv7a-unknown-linux-gnueabihf
```
Note also that `curl` appears two times.
