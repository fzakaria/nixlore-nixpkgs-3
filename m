From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-packages: factor package set construction into new file
Date: Wed, 12 Apr 2017 17:38:09 +0000
Message-ID: <24850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24850
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it a lot easier to replace the `haskell-packages.nix` used in nixpkgs while still using all the infrastructure that is available. Example:
```
let
  pkgs = import <nixpkgs> {};
  conf-set = import ./configuration-packages.nix { inherit pkgs; };
  conf-nix = import <nixpkgs/pkgs/development/haskell-modules/configuration-nix.nix> { inherit pkgs; };
  inherit (pkgs.lib) fix' extends makeExtensible;
  pkgset = pkgs.haskell.lib.makePackageSet {
    ghc = pkgs.haskell.compiler.ghc802;
    package-set = import ./packages.nix;
  };
in makeExtensible (extends conf-set (extends conf-nix pkgset))
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24850
base-commit: 5ba445752b007d7c407423d8014049edec7fddf5
