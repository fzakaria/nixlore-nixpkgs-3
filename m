From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Mon, 25 Jun 2018 20:33:36 +0000
Message-ID: <42060.c400086086@nixpkgs.nixlore.dev>
In-Reply-To: <42060@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#issuecomment-400086086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42060&attempt_id=b20d0ea4-8c6a-4e59-9965-991cf93c1a46)

Attempted: pkgsCross.avr-atmel.stdenv.cc.cc, arm-frc-linux-gnueabi-gcc, xbursttools

Partial log (click to expand)
```
./scripts/gcc-version.sh: line 27: gcc: command not found
make[1]: *** Documentation/Kbuild: Is a directory.  Stop.
make: *** [Makefile:1303: _clean_Documentation] Error 2
builder for '/nix/store/4yvlqmc3jwlc4n6rzpd6yhnrdccrinpd-linux-headers-4.15-mipsel-unknown-linux-uclibc.drv' failed with exit code 2
cannot build derivation '/nix/store/3jh74l4v7ks186cbyqml86khqr7ilpbz-uclibc-ng-1.0.30-mipsel-unknown-linux-uclibc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/93aafx897h811874drfs48dnmil8dzrd-mipsel-unknown-linux-uclibc-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9ppsjz7zab5a53rj0nwrl6qng4b85m4f-mipsel-unknown-linux-uclibc-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/yk6a70prln2bxxarad06jcs207n27k4i-mipsel-unknown-linux-uclibc-stage-final-gcc-debug-wrapper-7.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/w0qpj0v9n4gfl41imqsfmn5lwrrqb2hv-xburst-tools-2011-12-26.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/97pjzp3d5mkigl40l034ys7h8cjxmcz0-arm-frc-linux-gnueabi-stage-final-gcc-debug-7.3.0.drv', '/nix/store/apkyvqcypa2x9wkci1azd9pahxyic1jm-avr-unknown-none-stage-final-gcc-debug-7.3.0.drv', '/nix/store/w0qpj0v9n4gfl41imqsfmn5lwrrqb2hv-xburst-tools-2011-12-26.drv' failed
```
