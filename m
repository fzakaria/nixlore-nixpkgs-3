From: "Skyfold" <Skyfold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-20.03 pkgs.haskellPackages.shellFor missing hoogle
Date: Mon, 30 Mar 2020 14:58:27 +0000
Message-ID: <83783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83783
X-GitHub-Login: Skyfold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The Haskell packages `shellFor` function should provide a `hoogle` executable with a database filled with the specified packages when `withHoogle = true;`. However, for the latest commit on `nixos-20.03` the `hoogle` executable is missing. For both `nixos-19.09` and `nixos-unstable` `shellFor` provides the `hoogle` executable.

**To Reproduce**
Steps to reproduce the behavior:

1. save this as `nixos-20.03.nix`, then call `nix-shell --pure nixos-20.03.nix`
```
{ pkgs ? import <nixpkgs> {} }:

let

  nixpkgs-src = pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "b0c285807d6a9f1b7562ec417c24fa1a30ecc31a";
    sha256 = "0waapr7aqz0h1fy1fqlx981ygllh91qx9sz1l2j2h59s46cdircl";
  };
  nixpkgs = import nixpkgs-src {};

  shell = nixpkgs.haskellPackages.shellFor {
    packages = ps: [ ps.rio ];
    buildInputs = [ nixpkgs.haskellPackages.cabal-install ];
    withHoogle = true;
  };

in
  shell
```
2. Type `hoogle` in the resulting shell and see "command not found"

**Expected behavior**

I would expect `shellFor` to add `hoogle` to your path when `withHoogle = true;`. Here is the same setup as above, but using `nixos-19.09`. Load this in `nix-shell --pure` and you will get `hoogle`:
```
{ pkgs ? import <nixpkgs> {} }:

let

  nixpkgs-src = pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "c7363c2b97e0e4eb127e6a32b3207cc00eac3409";
    sha256 = "1cn175ghzg5nzchxzcmdbwj6143q0q7am1gqdpypjdbcdkpghrqp";
  };
  nixpkgs = import nixpkgs-src {};

  shell = nixpkgs.haskellPackages.shellFor {
    packages = ps: [ ps.rio ];
    buildInputs = [ nixpkgs.haskellPackages.cabal-install ];
    withHoogle = true;
  };

in
  shell
```
This one is for `nixos-unstable`:
```
{ pkgs ? import <nixpkgs> {} }:

let

  nixpkgs-src = pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "ae6bdcc53584aaf20211ce1814bea97ece08a248";
    sha256 = "0hjhznns1cxgl3hww2d5si6vhy36pnm53hms9h338v6r633dcy77";
  };
  nixpkgs = import nixpkgs-src {};

  shell = nixpkgs.haskellPackages.shellFor {
    packages = ps: [ ps.rio ];
    buildInputs = [ nixpkgs.haskellPackages.cabal-install ];
    withHoogle = true;
  };

in
  shell
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - haskellPackages.shellFor
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83783
