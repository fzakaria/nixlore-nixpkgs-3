From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hackage singletons library not buildable with ghc822
Date: Tue, 13 Feb 2018 15:42:51 +0000
Message-ID: <34937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34937
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The hackage library `singeltons` can't be built using the `ghc822` compiler.

### Steps to reproduce

build the following nix expression
```
{ nixpkgs ? import <nixpkgs> {} }:

let
  inherit (nixpkgs) pkgs;
  f = { mkDerivation, base, singletons, stdenv, transformers }:
      mkDerivation {
        pname = "myPkg";
        version = "0.0.1";
        src = ./.;
        libraryHaskellDepends = [ base singletons transformers ];
        description = "myPkg";
        license = stdenv.lib.licenses.mit;
      };
  drv = pkgs.haskell.packages.ghc822.callPackage f {};
in
  if pkgs.lib.inNixShell then drv.env else drv
```
Produces the following output:
```
these derivations will be built:
  /nix/store/sv976fklhx1gppbmmdc364klak36zp9d-th-desugar-1.6.drv
  /nix/store/zmgdcvkdhy94c1shqkfkn6clqv3rjz0w-singletons-2.2.drv
  /nix/store/s861fladjbx2i1gjabf9k0kmp2nyr1j9-ghc-8.2.2-with-packages.drv
building path(s) ‘/nix/store/799fwh8a99qyk4vw06294phby8rfylgn-th-desugar-1.6-doc’, ‘/nix/store/s8xhp2dknfwg5c2w4k4jilz81lnfry80-th-desugar-1.6’
setupCompilerEnvironmentPhase
Build with /nix/store/xjgn21ai9mg1ghfb1sb34wgarnpbcrzm-ghc-8.2.2.
unpacking sources
unpacking source archive /nix/store/f6a7mvyw5s0v1ri35jb1ya64xk2f4rf5-th-desugar-1.6.tar.gz
source root is th-desugar-1.6
setting SOURCE_DATE_EPOCH to timestamp 1463433875 of file th-desugar-1.6/th-desugar.cabal
patching sources
Replace Cabal file with edited version from http://hackage.haskell.org/package/th-desugar-1.6/revision/2.cabal.
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-th-desugar-1.6.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-th-desugar-1.6.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/s8xhp2dknfwg5c2w4k4jilz81lnfry80-th-desugar-1.6 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/799fwh8a99qyk4vw06294phby8rfylgn-th-desugar-1.6-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-th-desugar-1.6.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/s8xhp2dknfwg5c2w4k4jilz81lnfry80-th-desugar-1.6/lib/ghc-8.2.2/th-desugar-1.6 --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --enable-tests --ghc-option=-split-sections
Configuring th-desugar-1.6...
CallStack (from HasCallStack):
  die', called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:948:20 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:470:12 in Cabal-2.0.1.0:Distribution.Simple.Configure
  configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:570:20 in Cabal-2.0.1.0:Distribution.Simple
  confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.0.1.0:Distribution.Simple.UserHooks
  configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:174:19 in Cabal-2.0.1.0:Distribution.Simple
  defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:119:27 in Cabal-2.0.1.0:Distribution.Simple
  defaultMain, called at Setup.hs:2:8 in main:Main
Setup: Encountered missing dependencies:
template-haskell <2.12
builder for ‘/nix/store/sv976fklhx1gppbmmdc364klak36zp9d-th-desugar-1.6.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/s861fladjbx2i1gjabf9k0kmp2nyr1j9-ghc-8.2.2-with-packages.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/s861fladjbx2i1gjabf9k0kmp2nyr1j9-ghc-8.2.2-with-packages.drv’ failed
/nix/store/aq4sdb3v6j2p3d8a6vc6lxbz72q57csv-system-path/bin/nix-shell: failed to build all dependencies
```
The problem seems to be that `th-desugar-1.6` is attempted to be built using `ghc-8.2.2` which is bundled with `temlate-haskell-2.12.0.0` but `th-desugar-1.6` depends on `template-haskell <2.12`.

See [this page](https://ghc.haskell.org/trac/ghc/wiki/Commentary/Libraries/VersionHistory) for bundled version info.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 17.09.2987.59890bb1351 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(chisui): `""`
 - channels(root): `"nixos-17.09.2987.59890bb1351"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34937
