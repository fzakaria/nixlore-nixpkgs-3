From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 02 Apr 2020 08:31:32 +0000
Message-ID: <43795.c607701508@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-607701508
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build the derivation as suggested [by Will Dietz](https://github.com/NixOS/nixpkgs/pull/37598#issuecomment-375117019) for the target `aarch64-linux`:
```
NIX_PATH=nixpkgs=https://github.com/dtzWill/nixpkgs/archive/feature/ghc-cross-musl.tar.gz nix-build '<nixpkgs>' --arg crossSystem '{config="aarch64-linux-musl";}' -A haskell.packages.ghc842.hello
```
and got

> checking for setupterm in -lcurses... no
configure: error: in `/tmp/nix-build-aarch64-linux-musl-ghc-8.4.2.drv-0/ghc-8.4.2/libraries/terminfo/dist-boot/build':
configure: error: curses library not found, so this package cannot be built
See `config.log' for more details
libraries/ghci/ghc.mk:3: libraries/ghci/dist-boot/package-data.mk: No such file or directory
make[1]: *** [libraries/terminfo/ghc.mk:3: libraries/terminfo/dist-boot/package-data.mk] Error 1
make: *** [Makefile:123: all] Error 2
killing process 2301: No such process
builder for '/nix/store/jsxxibanbzagyjbjp3c2aq15w6dq6lpz-aarch64-linux-musl-ghc-8.4.2.drv' failed with exit code 2
cannot build derivation '/nix/store/hjhx2iwp4j7h35b6ajspjq5w1klzwqii-hello-1.0.0.2-aarch64-linux-musl.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hjhx2iwp4j7h35b6ajspjq5w1klzwqii-hello-1.0.0.2-aarch64-linux-musl.drv' failed

This basically means [my question](https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-607466064) can be answered yes.

Oh and I just found #37522, which seems to perfectly answer my question as well.
