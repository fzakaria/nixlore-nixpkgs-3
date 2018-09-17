From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript fail to build on darwin
Date: Mon, 17 Sep 2018 20:23:38 +0000
Message-ID: <42833.c422157691@nixpkgs.nixlore.dev>
In-Reply-To: <42833@nixpkgs.nixlore.dev>
References: <42833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42833#issuecomment-422157691
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I'm trying to install `purescript 0.12.0` on NixOS, and the `spdx-0.2.2.0` build is failing for me too, with the same `base >=4.2 && <4.11` error.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.69, NixOS, 19.03pre152504.56b9f6fc8e1 (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(aij): `""`
 - channels(root): `"nixos-19.03pre152634.218ce4de508"`

Full output:
```
# nixos-rebuild test
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
building Nix...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
building the system configuration...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
these derivations will be built:
  /nix/store/qpwv5yazcigphc9ajcj2gw17a84mwimy-spdx-0.2.2.0.drv
  /nix/store/f5pa05sgi3nw21d3pvky6a0vkxwx3yz1-purescript-0.12.0.drv
  /nix/store/7fnigib7vdaz79r73msk7hlqqyr5x0qf-system-path.drv
  /nix/store/z500ck2irrx2czgb0sjjswc41g21789r-dbus-1.drv
  /nix/store/ad2xasz7bnhsxwrvlsikjlnnf8kkxf0w-unit-dbus.service.drv
  /nix/store/w7j7lc4qzbvz7jmmcy32r7ja64pp3ckw-user-units.drv
  /nix/store/f1z884n6lw4llgkwsljad5j6r9lsrgn5-unit-systemd-fsck-.service.drv
  /nix/store/n6bkwyk8gj1rchgfqzm378k66w5m7ch8-unit-polkit.service.drv
  /nix/store/w81vzca4pxl7drhd6aiph5x5jmpgcmf5-unit-dbus.service.drv
  /nix/store/yzv04qnvzcmxw8g9n2d8jf0qlalvgsgr-unit-accounts-daemon.service.drv
  /nix/store/wgmbvb9b76mzhz7nviksy3iw1c2hnwv7-system-units.drv
  /nix/store/694ajf0ma7n37jc2xiadsbvb2iqcdhda-etc.drv
  /nix/store/p1pcn9rjih95fv794cvxjl2467k859lh-nixos-system-altos-19.03pre152634.218ce4de508.drv
building '/nix/store/qpwv5yazcigphc9ajcj2gw17a84mwimy-spdx-0.2.2.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/n5i1zdpmk2b1s3z96649xh8f9kr3g96s-ghc-8.4.3.
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/pbrqzrhhxqax45xp0lcr26l5pf0y061y-spdx-0.2.2.0.tar.gz
source root is spdx-0.2.2.0
setting SOURCE_DATE_EPOCH to timestamp 1497642994 of file spdx-0.2.2.0/tests/Tests.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j8 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/fvl9rxqbms7f45pcmgfp659zm669g394-spdx-0.2.2.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/xl8ss8vyrnlk6dki2x9dzn43wdqb7ard-spdx-0.2.2.0-doc/share/doc/spdx-0.2.2.0 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j8 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s2n99784krxl91mfw3cnn9ylbb5fjvkx-ncurses-6.1/lib --extra-lib-dirs=/nix/store/rxaclc3vhxbzgfllv7601i85z854h48a-gmp-6.1.2/lib
Using Parsec parser
Configuring spdx-0.2.2.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
base >=4.2 && <4.11

builder for '/nix/store/qpwv5yazcigphc9ajcj2gw17a84mwimy-spdx-0.2.2.0.drv' failed with exit code 1
cannot build derivation '/nix/store/f5pa05sgi3nw21d3pvky6a0vkxwx3yz1-purescript-0.12.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7fnigib7vdaz79r73msk7hlqqyr5x0qf-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z500ck2irrx2czgb0sjjswc41g21789r-dbus-1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yzv04qnvzcmxw8g9n2d8jf0qlalvgsgr-unit-accounts-daemon.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n6bkwyk8gj1rchgfqzm378k66w5m7ch8-unit-polkit.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f1z884n6lw4llgkwsljad5j6r9lsrgn5-unit-systemd-fsck-.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ad2xasz7bnhsxwrvlsikjlnnf8kkxf0w-unit-dbus.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w81vzca4pxl7drhd6aiph5x5jmpgcmf5-unit-dbus.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wgmbvb9b76mzhz7nviksy3iw1c2hnwv7-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/w7j7lc4qzbvz7jmmcy32r7ja64pp3ckw-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/694ajf0ma7n37jc2xiadsbvb2iqcdhda-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/p1pcn9rjih95fv794cvxjl2467k859lh-nixos-system-altos-19.03pre152634.218ce4de508.drv': 2 dependencies couldn't be built
error: build of '/nix/store/p1pcn9rjih95fv794cvxjl2467k859lh-nixos-system-altos-19.03pre152634.218ce4de508.drv' failed
```
Edit/PS: FWIW, the last successful build if purescript 0.12 I have is from nixpkgs dae9cf6106da19f79a39714f183ed253c62b32c5
