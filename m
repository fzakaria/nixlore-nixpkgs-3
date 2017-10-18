From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't override haskellPackages.cairo
Date: Wed, 18 Oct 2017 06:32:33 +0000
Message-ID: <30529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30529
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to override `cairo` in `haskellPackages` causes an infinite recursion error.

### Steps to reproduce
`default.nix`:
```nix
let haskellPackages = (import <nixpkgs> {}).haskellPackages.override {
    overrides = self: super: rec {
      cairo             = super.callHackage "cairo" "0.13.3.0" {};
      gtk2hs-buildtools = super.callHackage "gtk2hs-buildtools" "0.13.2.2" {};
    };
  };
in (haskellPackages.ghcWithPackages (p: [ p.cairo ])).cairo
```
Run `nix-build default.nix`

## Technical details

* System: Ubuntu 16.04.3 LTS
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1728.83388e7560
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30529
