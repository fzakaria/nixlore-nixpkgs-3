From: "KentJames" <KentJames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ihaskell install fails on macOS
Date: Thu, 22 Dec 2016 21:17:29 +0000
Message-ID: <21364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21364
X-GitHub-Login: KentJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ihaskell build fails completely on macOS Sierra.

It failed on ghc-parser-0.1.8.0 specifically.
```
setupCompileFlags: -package-db=/private/var/folders/by/mw_ml3rx2hg25s45hc_j5_fm0000gn/T/nix-build-ghc-parser-0.1.8.0.drv-0/package.conf.d -j4 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /private/var/folders/by/mw_ml3rx2hg25s45hc_j5_fm0000gn/T/nix-build-ghc-parser-0.1.8.0.drv-0/Main.o )

Setup.hs:2:1: warning: [-Wdeprecations]
    Module ‘System.Cmd’ is deprecated: Use "System.Process" instead
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/69q02xrmzfrcxqxvjxqkhhy5fgn7asxr-ghc-parser-0.1.8.0 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=clang --package-db=/private/var/folders/by/mw_ml3rx2hg25s45hc_j5_fm0000gn/T/nix-build-ghc-parser-0.1.8.0.drv-0/package.conf.d --ghc-option=-optl=-Wl,-headerpad_max_install_names --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests
unused rules: 20
shift/reduce conflicts:  42
reduce/reduce conflicts: 1
unused rules: 18
shift/reduce conflicts:  46
reduce/reduce conflicts: 1
unused rules: 18
shift/reduce conflicts:  46
reduce/reduce conflicts: 1
Configuring ghc-parser-0.1.8.0...
Setup: Encountered missing dependencies:
base >=4.6 && <4.9, ghc >=7.6 && <7.11
builder for ‘/nix/store/f4xvwx1hf6aibf0iq0mk2nnv8ikfip5x-ghc-parser-0.1.8.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/papmmm0nb2mamyz71lzq54l701vh452g-ghc-8.0.1-with-packages.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/mkkr6vb5l58xqi18s4qic5p9i76zbzx6-ihaskell-0.8.4.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/32bzi39iqcjgrkkqvcwmw6bq68wvd60q-ihaskell-with-packages.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/32bzi39iqcjgrkkqvcwmw6bq68wvd60q-ihaskell-with-packages.drv’ failed
```
### Steps to reproduce

`nix-env -iA nixpkgs.ihaskell`

## Technical details

* System: macOS Sierra 10.12.1
* Nix version: 1.11.4
* Nixpkgs version: 17.03pre96825.497e6d2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21364
