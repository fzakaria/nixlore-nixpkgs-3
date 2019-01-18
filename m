From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal-helper not building in 18.09
Date: Fri, 18 Jan 2019 00:39:13 +0000
Message-ID: <54230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54230
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cabal-helper has missing deps, resulting in ghc-mod not building:
```
setupCompileFlags: -package-db=/tmp/nix-build-cabal-helper-0.8.1.2.drv-0/setup-package.conf.d -j8 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-cabal-helper-0.8.1.2.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/9cq4mq9ng4ylkf6hra3nanvmgg6plg4z-cabal-helper-0.8.1.2 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/cmvg202x3xkxwhlgcj8n6lcg1yk51hvj-cabal-helper-0.8.1.2-doc/share/doc/cabal-helper-0.8.1.2 --with-gcc=gcc --package-db=/tmp/nix-build-cabal-helper-0.8.1.2.drv-0/package.conf.d --ghc-option=-j8 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --disable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/2lbhgxlrhgnij2c3bm719xidymmhp0m0-ncurses-6.1-20181027/lib --extra-lib-dirs=/nix/store/077sn4sz2mxzjm5zqlxxag2170jkkc5n-gmp-6.1.2/lib
Using Parsec parser
Configuring cabal-helper-0.8.1.2...
CallStack (from HasCallStack):
  die', called at ./Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.1-FmPcs9btIHM2Dcb9OsF5gI:Distribution.Simple.Configure
  configureFinalizedPackage, called at ./Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.1-FmPcs9btIHM2Dcb9OsF5gI:Distribution.Simple.Configure
  configure, called at ./Distribution/Simple.hs:596:20 in Cabal-2.2.0.1-FmPcs9btIHM2Dcb9OsF5gI:Distribution.Simple
  confHook, called at ./Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1-FmPcs9btIHM2Dcb9OsF5gI:Distribution.Simple.UserHooks
  configureAction, called at ./Distribution/Simple.hs:178:19 in Cabal-2.2.0.1-FmPcs9btIHM2Dcb9OsF5gI:Distribution.Simple
  defaultMainHelper, called at ./Distribution/Simple.hs:115:27 in Cabal-2.2.0.1-FmPcs9btIHM2Dcb9OsF5gI:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
pretty-show >=1.8.1 && <1.9, temporary >=1.2.1 && <1.3

builder for '/nix/store/61bbzd5lsmniiwsyacpghbkgwlljknm3-cabal-helper-0.8.1.2.drv' failed with exit code 1
cannot build derivation '/nix/store/h68wvidjqzbxk3z3v7blxsxbdkgx0p3s-ghc-mod-5.8.0.0.drv': 1 dependencies couldn't be built
```
### Steps to reproduce
```
nix-env -iA nixos.haskellPackages.cabal-helper
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-42-generic, Ubuntu, 18.04 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(brandon): `"nixpkgs-18.09.1922.97e0d53d669, nixos-18.09.1922.97e0d53d669"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/brandon/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54230
