From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wl-pprint-text build failure on GHC-7.10.1
Date: Tue, 07 Apr 2015 21:13:27 +0000
Message-ID: <7247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7247
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a transfer of issue https://github.com/ivan-m/wl-pprint-text/issues/1 to nixpkgs because it seems to be a problem with us instead of with that package.

Note that building the following nix expression succeeds:
``` nix
with (import <nixpkgs> {});
let pkg = haskell-ng.packages.ghc7101.callPackage
            ({ mkDerivation, base, stdenv, text }:
             mkDerivation {
               pname = "wl-pprint-text";
               version = "1.1.0.4";
               sha256 = "1xgizzimfw17mpmw2afvmnvyag976j8ggn7k5r564rkw9f0m6bgz";
               buildDepends = [ base text ];
               description = "A Wadler/Leijen Pretty Printer for Text values";
               license = stdenv.lib.licenses.bsd3;
             }) {};
in pkg
```
But the following fails:
```
nix-build -p haskell-ng.packages.ghc7101.wl-pprint-text
these derivations will be built:                                                                
  /nix/store/11b08fypd9iz2r6qda4p83kwi5v1p3jl-haskell-wl-pprint-text-1.1.0.4.drv
  /nix/store/9r7ym4g9fxbpv3kr6bx7j261nlc5vbpf-shell.drv
building path(s) ‘/nix/store/6mkdjkz43vglh2xz78wd44nc3v58g6ya-haskell-wl-pprint-text-1.1.0.4’
setupCompilerEnvironmentPhase
Build with /nix/store/pwgwx7p0r262rz8v26rp1mjw1z6cj8vb-ghc-7.10.1.
unpacking sources
unpacking source archive /nix/store/k4r5cf9sj0n636rwpg2h3c9wjfxrj8rx-wl-pprint-text-1.1.0.4.tar.gz
source root is wl-pprint-text-1.1.0.4
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haskell-wl-pprint-text-1.1.0.4.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-wl-pprint-text-1.1.0.4.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/6mkdjkz43vglh2xz78wd44nc3v58g6ya-haskell-wl-pprint-text-1.1.0.4 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=gcc --package-db=/tmp/nix-build-haskell-wl-pprint-text-1.1.0.4.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/6mkdjkz43vglh2xz78wd44nc3v58g6ya-haskell-wl-pprint-text-1.1.0.4/lib/ghc-7.10.1/wl-pprint-text-1.1.0.4 --ghc-option=-j1 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
Configuring wl-pprint-text-1.1.0.4...
Dependency base <5: using base-4.8.0.0
Dependency text >=0.11.0.0 && <1.3.0.0: using text-1.2.0.4
Using Cabal-1.22.2.0 compiled by ghc-7.10
Using compiler: ghc-7.10.1
Using install prefix:
/nix/store/6mkdjkz43vglh2xz78wd44nc3v58g6ya-haskell-wl-pprint-text-1.1.0.4
Binaries installed in:
/nix/store/6mkdjkz43vglh2xz78wd44nc3v58g6ya-haskell-wl-pprint-text-1.1.0.4/bin
Libraries installed in:
/nix/store/6mkdjkz43vglh2xz78wd44nc3v58g6ya-haskell-wl-pprint-text-1.1.0.4/lib/ghc-7.10.1/wl-pprint-text-1.1.0.4
Private binaries installed in:
/nix/store/6mkdjkz43vglh2xz78wd44nc3v58g6ya-haskell-wl-pprint-text-1.1.0.4/libexec
Data files installed in:
/nix/store/6mkdjkz43vglh2xz78wd44nc3v58g6ya-haskell-wl-pprint-text-1.1.0.4/share/x86_64-linux-ghc-7.10.1/wl-pprint-text-1.1.0.4
Documentation installed in:
/nix/store/6mkdjkz43vglh2xz78wd44nc3v58g6ya-haskell-wl-pprint-text-1.1.0.4/share/doc/x86_64-linux-ghc-7.10.1/wl-pprint-text-1.1.0.4
Configuration files installed in:
/nix/store/6mkdjkz43vglh2xz78wd44nc3v58g6ya-haskell-wl-pprint-text-1.1.0.4/etc
No alex found
Using ar found on system at:
/nix/store/1j0vizfh6kalnkxjbchladh2f2q3wrgf-binutils-2.23.1/bin/ar
No c2hs found
No cpphs found
Using gcc version 4.8.4 given by user at:
/nix/store/qq15h6yahg9xjgnm55l66rsyp0bw2hix-gcc-wrapper-4.8.4/bin/gcc
Using ghc version 7.10.1 found on system at:
/nix/store/pwgwx7p0r262rz8v26rp1mjw1z6cj8vb-ghc-7.10.1/bin/ghc
Using ghc-pkg version 7.10.1 found on system at:
/nix/store/pwgwx7p0r262rz8v26rp1mjw1z6cj8vb-ghc-7.10.1/bin/ghc-pkg
No ghcjs found
No ghcjs-pkg found
No greencard found
Using haddock version 2.16.0 found on system at:
/nix/store/pwgwx7p0r262rz8v26rp1mjw1z6cj8vb-ghc-7.10.1/bin/haddock
No happy found
Using haskell-suite found on system at: haskell-suite-dummy-location
Using haskell-suite-pkg found on system at: haskell-suite-pkg-dummy-location
No hmake found
Using hpc version 0.67 found on system at:
/nix/store/pwgwx7p0r262rz8v26rp1mjw1z6cj8vb-ghc-7.10.1/bin/hpc
Using hsc2hs version 0.67 found on system at:
/nix/store/pwgwx7p0r262rz8v26rp1mjw1z6cj8vb-ghc-7.10.1/bin/hsc2hs
Using hscolour version 1.22 found on system at:
/nix/store/jsnv3d99xla3qs0zkl9jb3v28sn8mg3v-hscolour-1.22/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/qq15h6yahg9xjgnm55l66rsyp0bw2hix-gcc-wrapper-4.8.4/bin/ld
No lhc found
No lhc-pkg found
No pkg-config found
Using strip version 2.23 found on system at:
/nix/store/1j0vizfh6kalnkxjbchladh2f2q3wrgf-binutils-2.23.1/bin/strip
Using tar found on system at:
/nix/store/s16y2pk8lljsm37b55h2dsl6gpbsb62g-gnutar-1.27.1/bin/tar
No uhc found
building
Building wl-pprint-text-1.1.0.4...
Preprocessing library wl-pprint-text-1.1.0.4...

Text/PrettyPrint/Leijen/Text.hs:119:1:
    parse error on input ‘import’
builder for ‘/nix/store/11b08fypd9iz2r6qda4p83kwi5v1p3jl-haskell-wl-pprint-text-1.1.0.4.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/9r7ym4g9fxbpv3kr6bx7j261nlc5vbpf-shell.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/9r7ym4g9fxbpv3kr6bx7j261nlc5vbpf-shell.drv’ failed
```
Note my nixpkgs is at https://github.com/NixOS/nixpkgs/commit/2b5fc4fd7390436a4dc3e12518c0e28480e79bbe.

@peti any idea why the manual nix expression succeeds but `haskell-ng.packages.ghc7101.wl-pprint-text` fails? Can you reproduce this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7247
