From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yesod-markdown fails to build
Date: Sat, 17 Nov 2018 18:27:09 +0000
Message-ID: <50516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50516
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Release 18.09 provides version v0.12.3 of yesod-markdown which fails to build. Version v0.12.4 of yesod-markdown fixes this issue.

### Steps to reproduce
```
% nix-env -iA nixpkgs.haskellPackages.yesod-markdown                                                                                                                     
installing 'yesod-markdown-0.12.3'
these derivations will be built:
  /nix/store/hxd4kd47h5x8shg1kn3vvx17i9fxfwjw-yesod-markdown-0.12.3.drv
building '/nix/store/hxd4kd47h5x8shg1kn3vvx17i9fxfwjw-yesod-markdown-0.12.3.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/n5i1zdpmk2b1s3z96649xh8f9kr3g96s-ghc-8.4.3.
ignoring (possibly broken) abi-depends field for packages
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/94ja337vqzvp1bmjidk4f8vlp5amqcip-yesod-markdown-0.12.3.tar.gz
source root is yesod-markdown-0.12.3
setting SOURCE_DATE_EPOCH to timestamp 1520429690 of file yesod-markdown-0.12.3/yesod-markdown.cabal
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/lbxx68lpamdrd5p91nqy8kcgk3pzlfww-yesod-markdown-0.12.3 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/xv4255z7223a5hnn9mb5hs0v2kn2dkj4-yesod-markdown-0.12.3-doc/share/doc/yesod-markdown-0.12.3 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j1 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s2n99784krxl91mfw3cnn9ylbb5fjvkx-ncurses-6.1/lib --extra-lib-dirs=/nix/store/rxaclc3vhxbzgfllv7601i85z854h48a-gmp-6.1.2/lib
Using Parsec parser
Configuring yesod-markdown-0.12.3...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
pandoc >=2.0 && <2.2

builder for '/nix/store/hxd4kd47h5x8shg1kn3vvx17i9fxfwjw-yesod-markdown-0.12.3.drv' failed with exit code 1
error: build of '/nix/store/hxd4kd47h5x8shg1kn3vvx17i9fxfwjw-yesod-markdown-0.12.3.drv' failed
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
% nix-shell -p nix-info --run "nix-info -m"           
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.797.617607e0437 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(pascal): `"nixos-19.03pre158246.6141939d6e0, nixos-small-18.09.1262.f99bab3e612, nixpkgs-18.09.1228.a4c4cbb613c"`
 - channels(root): `"nixos-18.09.797.617607e0437"`
 - nixpkgs: `/home/pascal/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50516
