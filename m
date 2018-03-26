From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.ghc841.singletons doesn't build
Date: Mon, 26 Mar 2018 11:11:56 +0000
Message-ID: <37856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37856
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`singletons` doesn't build on unstable.

The root cause seems to be that `th-desugar` 1.7 requires `template-haskell > 2.13` but ghc-8.4.1 only  provides `template-haskell 2.13.0.0` according to [this](https://ghc.haskell.org/trac/ghc/wiki/Commentary/Libraries/VersionHistory).

### Steps to reproduce

run `nix-shell -p haskell.packages.ghc841.singletons`
```
these derivations will be built:
  /nix/store/xwkim7v3f1yg36hs5j8llxca6nzqh66s-th-desugar-1.7.drv
  /nix/store/lr6la9ff8ixplcx6qz9bl3c5d9my8p59-singletons-2.3.1.drv
building '/nix/store/xwkim7v3f1yg36hs5j8llxca6nzqh66s-th-desugar-1.7.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/8cdbwmwrlx4hxnpvil2ddmnk7y2bki4s-ghc-8.4.1.
unpacking sources
unpacking source archive /nix/store/f60z0zpj4l9ifkicb71ni3q6zr2qx2r5-source
source root is source
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/th-desugar-1.7/revision/1.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-th-desugar-1.7.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-th-desugar-1.7.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/zc1xl30mih7gbjqif7nxnmf0s7d30ilk-th-desugar-1.7 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/cm7xknjiqrmpsc5z61wrrx4vy20sh8yj-th-desugar-1.7-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-th-desugar-1.7.drv-0/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=all-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s8c50k081m5xdc2lxz0dwimsnm74rlnb-ncurses-6.1/lib --extra-lib-dirs=/nix/store/7fd1hqfrw1w0csfiv3sic09dhcszgbcc-gmp-6.1.2/lib --extra-lib-dirs=/nix/store/s8c50k081m5xdc2lxz0dwimsnm74rlnb-ncurses-6.1/lib
Using Parsec parser
Configuring th-desugar-1.7...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
template-haskell >=2.8 && <2.13

builder for '/nix/store/xwkim7v3f1yg36hs5j8llxca6nzqh66s-th-desugar-1.7.drv' failed with exit code 1
cannot build derivation '/nix/store/lr6la9ff8ixplcx6qz9bl3c5d9my8p59-singletons-2.3.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lr6la9ff8ixplcx6qz9bl3c5d9my8p59-singletons-2.3.1.drv' failed
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09pre133621.56fb68dcef4 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(chisui): `""`
 - channels(root): `"nixos-18.09pre133621.56fb68dcef4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37856
