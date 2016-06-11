From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell package hdocs is broken in unstable.
Date: Sat, 11 Jun 2016 21:45:00 +0000
Message-ID: <16156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16156
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to install hdocs from unstable, I get the following:

```
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz -p "haskell.packages.ghc7103.ghcWithPackages (pkgs: [pkgs.hdocs])" 
these derivations will be built:
  /nix/store/abcnjqb3mddl4l2ad3z9m9jf7b7s749x-hdocs-0.5.0.0.drv
  /nix/store/finjj64h410yz01ilg5zikc3m5pvfzqv-ghc-7.10.3.drv
building path(s) ‘/nix/store/ypnpm4blff38fxl8dmawga2kslh50131-hdocs-0.5.0.0’
setupCompilerEnvironmentPhase
Build with /nix/store/xijka1pvhm02w4phzpp21b3iazkd4h0c-ghc-7.10.3.
unpacking sources
unpacking source archive /nix/store/sdl9a4xbl0spxfkqg974ascvd59ljy64-hdocs-0.5.0.0.tar.gz
source root is hdocs-0.5.0.0
setting SOURCE_DATE_EPOCH to timestamp 1464042402 of file hdocs-0.5.0.0/tools/hdocs.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-hdocs-0.5.0.0.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-hdocs-0.5.0.0.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/ypnpm4blff38fxl8dmawga2kslh50131-hdocs-0.5.0.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-hdocs-0.5.0.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/ypnpm4blff38fxl8dmawga2kslh50131-hdocs-0.5.0.0/lib/ghc-7.10.3/hdocs-0.5.0.0 --enable-split-objs --disable-library-profiling --disable-executable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring hdocs-0.5.0.0...
Setup: At least the following dependencies are missing:
haddock-library ==1.2.*
builder for ‘/nix/store/abcnjqb3mddl4l2ad3z9m9jf7b7s749x-hdocs-0.5.0.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/finjj64h410yz01ilg5zikc3m5pvfzqv-ghc-7.10.3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/finjj64h410yz01ilg5zikc3m5pvfzqv-ghc-7.10.3.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
### Steps to reproduce

Run the following:
`nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz -p "haskell.packages.ghc7103.ghcWithPackages (pkgs: [pkgs.hdocs])"`
## Technical details
- System: `16.03.909.f199be0 (Emu)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.03.909.f199be0"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16156
