From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mark packages as broken when their dependencies cannot be met (was font-lock-plus missing from emacsPackages)
Date: Wed, 18 Oct 2017 10:34:18 +0000
Message-ID: <30532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30532
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Package `font-lock-plus` missing from latest `melpa` generation.
This breaks `all-the-icons` and all packages depending on it.

### Steps to reproduce
Try to use anything depending on `emacsPackages.font-lock-plus`.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
18.03.git.16ff6c3456M (Impala)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.15
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
18.03.git.16ff6c3456M
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30532
