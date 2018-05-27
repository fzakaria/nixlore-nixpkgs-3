From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pandoc-crossref is broken
Date: Sun, 27 May 2018 06:36:26 +0000
Message-ID: <41129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41129
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

pandoc-crossref on nixpkgs-unstable does not build.

### Steps to reproduce
```
nix-env -iA nixpkgs.haskellPackages.pandoc-crossref
installing 'pandoc-crossref-0.3.2.0'
these derivations will be built:
  /nix/store/p6g54z8qdv9h79c2vrnwi20rcnk1jg6q-pandoc-crossref-0.3.2.0.drv
building '/nix/store/p6g54z8qdv9h79c2vrnwi20rcnk1jg6q-pandoc-crossref-0.3.2.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/3cv3s9lv79qjkqyafbclbk03gz5z813w-ghc-8.2.2.
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/n1br3kd6444k5kjrk819pl3dndqw333q-pandoc-crossref-0.3.2.0.tar.gz
source root is pandoc-crossref-0.3.2.0
setting SOURCE_DATE_EPOCH to timestamp 1525210502 of file pandoc-crossref-0.3.2.0/test/test-pandoc-crossref.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/y098wv58kk9jgnwwg2avmhhc79fnb0yv-pandoc-crossref-0.3.2.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --datadir=/nix/store/vxrq5v6qr4vx3zpb24p7i0s7s0s2vv96-pandoc-crossref-0.3.2.0-data/share/ghc-8.2.2 --docdir=/nix/store/pl67q512qn7pl0bc44vc3xvm84mn3nwk-pandoc-crossref-0.3.2.0-doc/share/doc --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/v4fkzi98745wi8psjdvfsp8nn6ygx9ww-ncurses-6.1/lib --extra-lib-dirs=/nix/store/hwkkw10kb5w600c3dvv061gn1ld5fbja-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/v4fkzi98745wi8psjdvfsp8nn6ygx9ww-ncurses-6.1/lib
Configuring pandoc-crossref-0.3.2.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:948:20 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:470:12 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:570:20 in Cabal-2.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:174:19 in Cabal-2.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:119:27 in Cabal-2.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
base >=4.11 && <5, pandoc ==2.2.*
builder for '/nix/store/p6g54z8qdv9h79c2vrnwi20rcnk1jg6q-pandoc-crossref-0.3.2.0.drv' failed with exit code 1
error: build of '/nix/store/p6g54z8qdv9h79c2vrnwi20rcnk1jg6q-pandoc-crossref-0.3.2.0.drv' failed
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.42, NixOS, 18.09pre140682.5da85431fb1 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.09pre140682.5da85431fb1"`
 - channels(delta): `"nixpkgs-18.09pre140731.c29d2fde74d"`
 - nixpkgs: `/home/delta/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41129
