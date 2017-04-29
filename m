From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't install pyside for python3
Date: Sat, 29 Apr 2017 15:42:30 +0000
Message-ID: <25328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25328
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The dependent package `pyside-apiextractor-0.10.10` for `pyside` uses `libxml2` which is not supported for `python3`.

### Steps to reproduce

Just install `python3Package.pyside`:
```sh
[18:36] igor@nixos-pc .nixpkgs (master *) $ nix-shell -p python3Packages.pyside --show-trace
error: while evaluating the attribute ‘buildInputs’ of the derivation ‘shell’ at /nix/store/dvxlg0zbpvkn8qv9dpqvia56cbvknipj-nixos-17.09pre106299.7f3b857d0d/nixos/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating the attribute ‘buildInputs’ of the derivation ‘python3.5-pyside-1.2.4’ at /nix/store/dvxlg0zbpvkn8qv9dpqvia56cbvknipj-nixos-17.09pre106299.7f3b857d0d/nixos/pkgs/development/interpreters/python/mk-python-derivation.nix:56:3:
while evaluating the attribute ‘buildInputs’ of the derivation ‘pyside-generatorrunner-0.6.16’ at /nix/store/dvxlg0zbpvkn8qv9dpqvia56cbvknipj-nixos-17.09pre106299.7f3b857d0d/nixos/pkgs/development/python-modules/pyside/generatorrunner.nix:4:3:
while evaluating the attribute ‘buildInputs’ of the derivation ‘pyside-apiextractor-0.10.10’ at /nix/store/dvxlg0zbpvkn8qv9dpqvia56cbvknipj-nixos-17.09pre106299.7f3b857d0d/nixos/pkgs/development/python-modules/pyside/apiextractor.nix:4:3:
while evaluating ‘getOutput’ at /nix/store/dvxlg0zbpvkn8qv9dpqvia56cbvknipj-nixos-17.09pre106299.7f3b857d0d/nixos/lib/attrsets.nix:450:23, called from undefined position:
while evaluating ‘getCrossDrv’ at /nix/store/dvxlg0zbpvkn8qv9dpqvia56cbvknipj-nixos-17.09pre106299.7f3b857d0d/nixos/pkgs/stdenv/generic/default.nix:133:21, called from undefined position:
libxml2 not supported for interpreter python3.5m
```
## Technical details

* System: `NixOS: 17.09pre106299.7f3b857d0d (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.9`
* Nixpkgs version: `17.09pre106299.7f3b857d0d`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25328
