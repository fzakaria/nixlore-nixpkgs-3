From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.ghc841.either fails to build
Date: Tue, 06 Mar 2018 12:23:17 +0000
Message-ID: <36374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36374
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskell.packages.ghc841.either` doesn't build because the dependency `free >=4.9 && <5` can't be satisfied.

### Steps to reproduce

run `nix-shell -p haskell.packages.ghc841.either`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(chisui): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

### Build log
```
these derivations will be built:
  /nix/store/56sijqd9n72m9wwv83fa5aknr4hs0qv6-either-4.5.drv
building '/nix/store/56sijqd9n72m9wwv83fa5aknr4hs0qv6-either-4.5.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/m1imbgb4mryjk59sm2zn9s7zs7wi590z-ghc-8.4.0.20180224.
unpacking sources
unpacking source archive /nix/store/vb621614h7gxyxjjpr2m9bi58182px6n-either-4.5.tar.gz
source root is either-4.5
setting SOURCE_DATE_EPOCH to timestamp 1508347623 of file either-4.5/.vim.custom
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-either-4.5.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-either-4.5.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/6al164padkfsmzdx9s52b1bl3yj8qydn-either-4.5 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/6m18rjsblp396bibjvz50zmxmy9cx3qf-either-4.5-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-either-4.5.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/6al164padkfsmzdx9s52b1bl3yj8qydn-either-4.5/lib/ghc-8.4.0.20180224/either-4.5 --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --enable-tests --ghc-option=-split-sections --extra-lib-dirs=/nix/store/069g827lh3hrhp4vkcq3rsh5jh65pm3l-ncurses-6.0-20171125/lib --extra-lib-dirs=/nix/store/8qfd8gx0j3yzamkrbrfz5kc00h4cqd1q-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/069g827lh3hrhp4vkcq3rsh5jh65pm3l-ncurses-6.0-20171125/lib
Using Parsec parser
Configuring either-4.5...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:953:20 in Cabal-2.1.0.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:458:12 in Cabal-2.1.0.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:571:20 in Cabal-2.1.0.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.1.0.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:177:19 in Cabal-2.1.0.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:114:27 in Cabal-2.1.0.0:Distribution.Simple
  defaultMain, called at Setup.lhs:7:10 in main:Main
Setup: Encountered missing dependencies:
free >=4.9 && <5

builder for '/nix/store/56sijqd9n72m9wwv83fa5aknr4hs0qv6-either-4.5.drv' failed with exit code 1
error: build of '/nix/store/56sijqd9n72m9wwv83fa5aknr4hs0qv6-either-4.5.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36374
