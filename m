From: "jafonsor" <jafonsor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't install haskellPackages.keter
Date: Fri, 13 Sep 2019 07:46:03 +0000
Message-ID: <68629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68629
X-GitHub-Login: jafonsor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm new to nix and I don't know if this is the right place to report  this issue.

**Describe the bug**
I was installing the haskell package 'keter' but it failed to build with the error:
```
# nix-env -f "<nixpkgs>" -iA haskellPackages.keter 
installing 'keter-1.4.3.2'
these derivations will be built:
  /nix/store/iy984y3f3jwfji9xs1p99w6i5x99wx84-keter-1.4.3.2.drv
building '/nix/store/iy984y3f3jwfji9xs1p99w6i5x99wx84-keter-1.4.3.2.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/n5i1zdpmk2b1s3z96649xh8f9kr3g96s-ghc-8.4.3.
ignoring (possibly broken) abi-depends field for packages
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/d5s2j2vwfrb7w9wqpzd9rgm0x5lzh2hd-keter-1.4.3.2.tar.gz
source root is keter-1.4.3.2
setting SOURCE_DATE_EPOCH to timestamp 1471389908 of file keter-1.4.3.2/README.md
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j8 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /build/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/5v6g7jj1b16qw0ndapnq27z2hlc3qkhz-keter-1.4.3.2 --libdir=$prefix/lib/$compiler --libsubdir=$abi/$libname --docdir=/nix/store/jdj2xr14n3vbd9n4azx5y8s8ikpxaqsf-keter-1.4.3.2-doc/share/doc/keter-1.4.3.2 --with-gcc=gcc --package-db=/build/package.conf.d --ghc-option=-j8 --disable-split-objs --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --enable-library-vanilla --enable-library-for-ghci --ghc-option=-split-sections --extra-lib-dirs=/nix/store/s2n99784krxl91mfw3cnn9ylbb5fjvkx-ncurses-6.1/lib --extra-lib-dirs=/nix/store/rxaclc3vhxbzgfllv7601i85z854h48a-gmp-6.1.2/lib
Using Parsec parser
Configuring keter-1.4.3.2...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:958:20 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:462:12 in Cabal-2.2.0.1:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.2.0.1:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.2.0.1:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.2.0.1:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.2.0.1:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
http-reverse-proxy >=0.4.2 && <0.5, unix-compat >=0.3 && <0.5

builder for '/nix/store/iy984y3f3jwfji9xs1p99w6i5x99wx84-keter-1.4.3.2.drv' failed with exit code 1
error: build of '/nix/store/iy984y3f3jwfji9xs1p99w6i5x99wx84-keter-1.4.3.2.drv' failed
```
**To Reproduce**
Run this `nix-env -f "<nixpkgs>" -iA haskellPackages.keter`

**Expected behavior**
Package keter is compiled and installed.

**Additional context**
```
# nix-channel --list
nixos-16.03 https://nixos.org/channels/nixos-16.03
nixos-17.09 https://nixos.org/channels/nixos-17.09
nixpkgs https://releases.nixos.org/nixos/18.09/nixos-18.09beta609.3768913cc9e
```
**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.0-27-generic, Ubuntu, 18.04.3 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.1`
 - channels(joao): `"nixpkgs-18.09beta609.3768913cc9e"`
 - nixpkgs: `/home/joao/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
-  haskellPackages.keter 
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68629
