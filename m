From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build-idris-package: attribute "gnome" missing
Date: Tue, 27 Sep 2016 03:09:33 +0000
Message-ID: <18998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18998
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to build an Idris package, and I think `build-idris-package` might be broken. I can't install `wl-pprint`:
```
error: attribute ‘gnome’ missing, at /home/siddharthist/code/nixpkgs/pkgs/development/idris-modules/default.nix:9:42
```
The same thing happens when I try to build a package of my own with this very simple `default.nix`:
``` nix
let
  pkgs = import <nixpkgs> {};
  stdenv = pkgs.stdenv;
in rec {
  lamatrix = pkgs.idrisPackages.build-idris-package {
    name = "lamatrix";
    version = "1";
    src = ./.;
    buildInputs = with pkgs; [
      haskellPackages.idris
      gmp
    ];
  };
}
```
### Steps to reproduce
1. `nix-env -f '<nixpkgs>' -iA idrisPackages.wl-pprint`
   or
2. Copy/paste that `default.nix`
3. `nix-build -A lamatrix`
## Technical details
- System: `17.03.git.da514a2 (Gorilla)`
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18998
