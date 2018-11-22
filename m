From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20181018 -> 0.0.20181119
Date: Thu, 22 Nov 2018 13:38:05 +0000
Message-ID: <50833.c441033472@nixpkgs.nixlore.dev>
In-Reply-To: <50833@nixpkgs.nixlore.dev>
References: <50833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50833#issuecomment-441033472
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `linuxPackages.wireguard`:

```
building '/nix/store/dgrm1dm1gqipiaj40klg4nkf7kb7njk0-wireguard-0.0.20181119.drv'...
unpacking sources
unpacking source archive /nix/store/8l6m78a5ss6clr6fwd025py8rvs30p19-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
  CC [M]  /build/source/src/main.o
  CC [M]  /build/source/src/noise.o
  CC [M]  /build/source/src/device.o
  CC [M]  /build/source/src/peer.o
  CC [M]  /build/source/src/timers.o
  CC [M]  /build/source/src/queueing.o
  CC [M]  /build/source/src/send.o
  CC [M]  /build/source/src/receive.o
  CC [M]  /build/source/src/socket.o
  CC [M]  /build/source/src/hashtables.o
  CC [M]  /build/source/src/allowedips.o
  CC [M]  /build/source/src/ratelimiter.o
  CC [M]  /build/source/src/cookie.o
  CC [M]  /build/source/src/netlink.o
  CC [M]  /build/source/src/crypto/zinc/chacha20/chacha20.o
  PERLASM /build/source/src/crypto/zinc/chacha20/chacha20-x86_64.S
/bin/sh: perl: not found
make[4]: *** [/build/source/src/crypto/Kbuild.include:43: /build/source/src/crypto/zinc/chacha20/chacha20-x86_64.S] Error 127
make[4]: *** Deleting file '/build/source/src/crypto/zinc/chacha20/chacha20-x86_64.S'
make[3]: *** [/nix/store/rnp271xyg0vq1if976gigl33hsmqhg2r-linux-4.14.82-dev/lib/modules/4.14.82/source/Makefile:1527: _module_/build/source/src] Error 2
make[2]: *** [Makefile:146: sub-make] Error 2
make[1]: *** [Makefile:24: __sub-make] Error 2
make: *** [Makefile:36: module] Error 2
builder for '/nix/store/dgrm1dm1gqipiaj40klg4nkf7kb7njk0-wireguard-0.0.20181119.drv' failed with exit code 2
error: build of '/nix/store/dgrm1dm1gqipiaj40klg4nkf7kb7njk0-wireguard-0.0.20181119.drv' failed
```
