From: "coot" <coot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: profiteur: fails to build (missing dependency)
Date: Thu, 10 May 2018 14:33:40 +0000
Message-ID: <40288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40288
X-GitHub-Login: coot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Trying to install `profiteur` using `ghc822.ghcWithPackages` failes.

## Technical details
```
installing 'ghc-8.2.2-with-packages'
these derivations will be built:
  /nix/store/1x006fmhdqggwybxcriz0w28q3183hl0-profiteur-0.4.4.0.drv
  /nix/store/zm2xanbw73rajyp6qypd9bqv75q4x6qf-ghc-8.2.2-with-packages.drv
building path(s) ‘/nix/store/aisd28w5036qg7m6pkx9rnprvnlgzray-profiteur-0.4.4.0-doc’, ‘/nix/store/b2w55nazwfh0qz5qvda6m624zicgrxm7-profiteur-0.4.4.0’, ‘/nix/store/j7zvrvk0ad5zci10x5zprgbl5hqr7a5s-profiteur-0.4.4.0-data’
setupCompilerEnvironmentPhase
Build with /nix/store/2pdyyxb4dzhrbpyhq57rwnn8nahahr9f-ghc-8.2.2.
unpacking sources
unpacking source archive /nix/store/2gqha842qx9w85lrs0gc0h8cq0m7g8s2-profiteur-0.4.4.0.tar.gz
source root is profiteur-0.4.4.0
setting SOURCE_DATE_EPOCH to timestamp 1514392051 of file profiteur-0.4.4.0/src/Profiteur/Parser.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-profiteur-0.4.4.0.drv-0/package.conf.d -j8 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-profiteur-0.4.4.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/b2w55nazwfh0qz5qvda6m624zicgrxm7-profiteur-0.4.4.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --datadir=/nix/store/j7zvrvk0ad5zci10x5zprgbl5hqr7a5s-profiteur-0.4.4.0-data/share/ghc-8.2.2 --docdir=/nix/store/aisd28w5036qg7m6pkx9rnprvnlgzray-profiteur-0.4.4.0-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-profiteur-0.4.4.0.drv-0/package.conf.d --ghc-option=-j8 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s8c50k081m5xdc2lxz0dwimsnm74rlnb-ncurses-6.1/lib --extra-lib-dirs=/nix/store/7fd1hqfrw1w0csfiv3sic09dhcszgbcc-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/s8c50k081m5xdc2lxz0dwimsnm74rlnb-ncurses-6.1/lib
Configuring profiteur-0.4.4.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:948:20 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:470:12 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:570:20 in Cabal-2.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:174:19 in Cabal-2.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:119:27 in Cabal-2.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
js-jquery >=3.1 && <3.3
builder for ‘/nix/store/1x006fmhdqggwybxcriz0w28q3183hl0-profiteur-0.4.4.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/zm2xanbw73rajyp6qypd9bqv75q4x6qf-ghc-8.2.2-with-packages.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/zm2xanbw73rajyp6qypd9bqv75q4x6qf-ghc-8.2.2-with-packages.drv’ failed
```
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.5-gentoo-nvidia, Gentoo, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `""`
 - channels(marcin): `"nixpkgs-18.09pre135295.392874b9b14, nixos-17.09-17.09.2253.559ebb7ed02"`
 - nixpkgs: `/home/marcin/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40288
