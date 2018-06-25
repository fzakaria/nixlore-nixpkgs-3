From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Mon, 25 Jun 2018 19:25:39 +0000
Message-ID: <42060.c400067191@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#issuecomment-400067191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42060&attempt_id=202dc9b5-3ade-4029-9922-83a9827dd84c)

Attempted: pkgsCross.avr-atmel.stdenv.cc.cc, arm-frc-linux-gnueabi-gcc, xbursttools

Partial log (click to expand)
```
 # include <sgidefs.h>
           ^~~~~~~~~~~
compilation terminated.
make: *** [libpthread/nptl/sysdeps/unix/sysv/linux/Makefile.commonarch:137: libpthread/nptl/sysdeps/unix/sysv/linux/lowlevelrwlock.h] Error 1
builder for '/nix/store/7wydjyh3nbizkbmsx1vdsch7w4sbfvrl-uclibc-ng-1.0.30-mipsel-unknown-linux-uclibc.drv' failed with exit code 2
cannot build derivation '/nix/store/5p52ipkj5l5mf73qi3qv30n8q7zaq8ac-mipsel-unknown-linux-uclibc-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3h5mv58c8j1ri058ishyba64m65mksgr-mipsel-unknown-linux-uclibc-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r7x4qy2645g8xlgc2f872w42ggg0ha7r-mipsel-unknown-linux-uclibc-stage-final-gcc-debug-wrapper-7.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/w5gxkf3y973v3cq73s602fykpvlnaqly-xburst-tools-2011-12-26.drv': 1 dependencies couldn't be built
error: build of '/nix/store/18qgdpyvmps8n0wlpfw0vls8lbxldy07-avr-unknown-none-stage-final-gcc-debug-7.3.0.drv', '/nix/store/w5gxkf3y973v3cq73s602fykpvlnaqly-xburst-tools-2011-12-26.drv' failed
```
