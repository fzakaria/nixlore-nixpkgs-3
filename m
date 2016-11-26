From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithPackages sets NIX_GHC_LIBDIR incorrectly.
Date: Sat, 26 Nov 2016 12:06:31 +0000
Message-ID: <20730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20730
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The shell hook in the `env` attribute of a `ghcWithPackages` derivation sets `NIX_GHC_LIBDIR` with the ghc derivation full name, rather than just the executable name and numeric version.

This isn't usually noticed because the ghc itself is wrapped with a wrapper which provides these correctly. Tools such as `HaRe` fail to work in this environment though.

### Steps to reproduce

Run:
```bash
nix-shell -E '((import <nixpkgs> {}).haskellPackages.callPackage ({mkDerivation, acme-dont}: mkDerivation{pname=""; version=""; libraryHaskellDepends=[acme-dont]; license=""; src=./.;}) {}).env' --run 'echo $NIX_GHC_LIBDIR'
```
Observe that the directory printed does not exist.

## Technical details

* Nixpkgs version: "17.03pre96205.8f63cc6"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20730
