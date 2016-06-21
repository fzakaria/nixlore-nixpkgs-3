From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Override doesn't compose
Date: Tue, 21 Jun 2016 11:45:46 +0000
Message-ID: <16394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16394
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Calling `override` on an already overriden value seems to override the base value, instead of the result of the first override.
### Steps to reproduce

Run `nix-instantiatiate --eval` on this file:
``` nix
let
  pkgs = import <nixpkgs> {};

  hp = pkgs.haskell.packages.ghc7103;

  o1 = hp.override {
    overrides = self: super: {
      a = "hello";
    };
  };

  o2 = o1.override {
    overrides = self: super: {
      b = super.a;
    };
  };

in

  o2.b
```
### Expected result

`"hello"`
### Actual result

`error: attribute ‘a’ missing, at /path/to/override.nix:14:11
(use ‘--show-trace’ to show detailed location information)`
## Technical details
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre83147.df89584

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16394
