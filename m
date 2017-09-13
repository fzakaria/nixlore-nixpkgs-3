From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.statgrab fails with an underlying library dependency failure
Date: Wed, 13 Sep 2017 04:55:35 +0000
Message-ID: <29297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29297
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Attempting to install `haskellPackages.statgrab` results in a compile time failure because the underlying statgrab C library was not found:
```
Setup: Missing dependency on a foreign library:
* Missing (or bad) header file: statgrab.h
* Missing C library: statgrab
This problem can usually be solved by installing the system package that
provides this library (you may need the "-dev" version). If the library is
already installed but in a non-standard location then you can use the flags
--extra-include-dirs= and --extra-lib-dirs= to specify where it is.
If the header file does exist, it may contain errors that are caught by the C
compiler at the preprocessing stage. In this case you can re-run configure
with the verbosity flag -v3 to see the error messages.
```
### Steps to reproduce

Install `haskellPackages.statgrab`:

`nix-env -f '<nixos>' -iA haskellPackages.statgrab`

Or, depend on `statgrab` in a Haskell project.

## Technical details

* System: NixOS: 17.03.1645.08bc48049c (Gorilla)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: 17.03.1769.da2159dafb
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29297
