From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell packages that depend on JVM fail to build: "missing C library: jvm"
Date: Thu, 24 Nov 2016 00:41:34 +0000
Message-ID: <20669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20669
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Haskell packages that depend on `jvm` (just `jni` and `HJVM` as far as I can tell) fail to build on both NixOS and OS X with the following error message:
```
Setup: Missing dependency on a foreign library:
* Missing C library: jvm
This problem can usually be solved by installing the system package that
provides this library (you may need the "-dev" version). If the library is
already installed but in a non-standard location then you can use the flags
--extra-include-dirs= and --extra-lib-dirs= to specify where it is.
```
Both look like this in `hackage-packages.nix`:
```
"HJVM" = callPackage ({ ... }:
  mkDerivation {
    ...
    librarySystemDepends = [ jvm ];
    ...
  }) {jvm = null;};
```
They don't build by themselves. I also tried building them with `{ jvm = openjdk7 }` and `{ jvm = gcj }` (via `haskellPackages.callPackage haskellPackages.jni { jvm = gcj; }`), but that didn't work either.

### Steps to reproduce

Build `haskellPackages.HJVM` or `haskellPackages.jni`:

    nix-repl> :l <nixpkgs>
    nix-repl> :b haskellPackages.HJVM

## Technical details

* System: NixOS and OS X
* Nix version: nix-env (Nix) 1.11.2
* Nixpkgs version: 17.03pre96005.caa81f7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20669
