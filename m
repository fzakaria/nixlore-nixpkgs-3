From: "ijaketak" <ijaketak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.dhall_1_28_0: fails to build
Date: Thu, 19 Dec 2019 08:51:03 +0000
Message-ID: <75930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75930
X-GitHub-Login: ijaketak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**
```
$ nix-shell -p spago
these derivations will be built:
  /nix/store/7x72cg7qgxii2qjbsqjczik5a7hmq24r-dhall-1.28.0.drv
  /nix/store/xc4cfs0bzs9cnaz3q33gpla69790m2qa-spago-0.12.1.0.drv
building '/nix/store/7x72cg7qgxii2qjbsqjczik5a7hmq24r-dhall-1.28.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/nzzhz5cgs5cj77lrbkb1i7pgq14kvkv0-ghc-8.6.5.
unpacking sources
unpacking source archive /nix/store/wfynxjvb0ii5ijhdbcbmf92fnhrzw8zp-dhall-1.28.0.tar.gz
source root is dhall-1.28.0
setting SOURCE_DATE_EPOCH to timestamp 1575603995 of file dhall-1.28.0/tests/tutorial/unions4B.dhall
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/7p5vgnsk5n5pgvi1vrvnac8lr4f3r368-dhall-1.28.0 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/64xii87l4q7hk8ll1ik3wkqaq0rj469a-dhall-1.28.0-doc/share/doc/dhall-1.28.0 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j4 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic
--disable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/3cz3xgnghkpy41ab9hcj7011sqbrpg4n-ncurses-6.1-20190112/lib --extra-lib-dirs=/nix/store/zdl0hjgkyiclzzgdi0q4z2zm78zdvnif-libffi-3.3/lib --extra-lib-dirs=/nix/store/vs2f5x2r7h2gdz2qps1ylvnbvcapzrq8-gmp-6.1.2/lib
Using Parsec parser
Configuring dhall-1.28.0...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:950:20 in Cabal-2.4.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:460:12 in Cabal-2.4.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.4.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.4.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.4.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.4.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
prettyprinter >=1.5.1 && <1.6

builder for '/nix/store/7x72cg7qgxii2qjbsqjczik5a7hmq24r-dhall-1.28.0.drv' failed with exit code 1
cannot build derivation '/nix/store/xc4cfs0bzs9cnaz3q33gpla69790m2qa-spago-0.12.1.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xc4cfs0bzs9cnaz3q33gpla69790m2qa-spago-0.12.1.0.drv' failed
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- haskellPackages.dhall_1_28_0
- haskellPackages.dhall-bash_1_0_25
- haskellPackages.dhall-json_1_6_0
- spago
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75930
