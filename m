From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphics-drawingcombinators doesn't build
Date: Mon, 29 Jan 2018 19:02:57 +0000
Message-ID: <34394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34394
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Error

> [neo@nixos:~/Forks/nodejs-exec]$ nix-build "<nixpkgs>" -A haskellPackages.graphics-drawingcombinators
> these derivations will be built:
>   /nix/store/rxi3hv3grb5vkjfbspaypiin7fqn4zzw-graphics-drawingcombinators-1.5.1.drv
> building path(s) ‘/nix/store/s5mqar15syb1p56v4pzn29rdvf1sa16f-graphics-drawingcombinators-1.5.1-doc’, ‘/nix/store/yh6p0zln0vmn0qgcbjvyv2r1v63c5dwk-graphics-drawingcombinators-1.5.1’
> setupCompilerEnvironmentPhase
> Build with /nix/store/fd5vgah6xcwzy6xahlkl1xg637xy2n50-ghc-8.0.2.
> unpacking sources
> unpacking source archive /nix/store/srk2aam8ykg4wx7pk8wrhi6574bnilkl-graphics-drawingcombinators-1.5.1.tar.gz
> source root is graphics-drawingcombinators-1.5.1
> setting SOURCE_DATE_EPOCH to timestamp 1437778316 of file graphics-drawingcombinators-1.5.1/src/Graphics/DrawingCombinators.hs
> patching sources
> compileBuildDriverPhase
> setupCompileFlags: -package-db=/tmp/nix-build-graphics-drawingcombinators-1.5.1.drv-0/package.conf.d -j1 -threaded
> [1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-graphics-drawingcombinators-1.5.1.drv-0/Main.o )
> Linking Setup ...
> configuring
> configureFlags: --verbose --prefix=/nix/store/yh6p0zln0vmn0qgcbjvyv2r1v63c5dwk-graphics-drawingcombinators-1.5.1 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/s5mqar15syb1p56v4pzn29rdvf1sa16f-graphics-drawingcombinators-1.5.1-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-graphics-drawingcombinators-1.5.1.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/yh6p0zln0vmn0qgcbjvyv2r1v63c5dwk-graphics-drawingcombinators-1.5.1/lib/ghc-8.0.2/graphics-drawingcombinators-1.5.1 --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --enable-tests --ghc-option=-split-sections
> Configuring graphics-drawingcombinators-1.5.1...
> Setup: Encountered missing dependencies:
> OpenGL ==2.9.*
> builder for ‘/nix/store/rxi3hv3grb5vkjfbspaypiin7fqn4zzw-graphics-drawingcombinators-1.5.1.drv’ failed with exit code 1
> error: build of ‘/nix/store/rxi3hv3grb5vkjfbspaypiin7fqn4zzw-graphics-drawingcombinators-1.5.1.drv’ failed

### Steps to reproduce

    nix-build "<nixpkgs>" -A haskellPackages.graphics-drawingcombinators

## Technical details

    - system: `"x86_64-linux"`
    - host os: `Linux 4.9.78, NixOS, 17.09.2875.c2b668ee726 (Hummingbird)`
    - multi-user?: `yes`
    - sandbox: `no`
    - version: `nix-env (Nix) 1.11.16`
    - channels(root): `"nixpkgs-unstable-18.03pre126020.931a0b8be80, nixos-17.09.2875.c2b668ee726, nixos-unstable-18.03pre118631.66b63d2f5a"`
    - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34394
