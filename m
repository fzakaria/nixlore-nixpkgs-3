From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't override haskellPackages.binary
Date: Thu, 12 Oct 2017 15:45:20 +0000
Message-ID: <30355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30355
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to override `binary` in `haskellPackages` causes an infinite recursion error.

### Steps to reproduce
Create a `default.nix` with the following content:
```nix
let
  haskellPackages = (import <nixpkgs> {}).haskellPackages.override {
    overrides = self: super: {
      binary = super.callHackage "binary" "0.8.5.1" {};
    };
  };
in haskellPackages.ghcWithPackages (self: [ self.binary ])
```
and run `nix-build default.nix --show-trace`

## Technical details

* System: Ubuntu 16.04.3 LTS
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1547.2231575a7d
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30355
