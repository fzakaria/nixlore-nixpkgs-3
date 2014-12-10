From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell: Can't find latest version of package even though nix-env does.
Date: Wed, 10 Dec 2014 22:34:21 +0000
Message-ID: <5289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5289
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying out `nix-shell` for a Haskell project. I'm using this `default.nix` file in my project:
```
  1 { haskellPackages ? (import <nixpkgs> {}).haskellPackages }:
  2
  3 let
  4   inherit (haskellPackages)
  5     cabal
  6     cabalInstall
  7     text
  8     mtl
  9     transformers;
 10 in
 11   cabal.mkDerivation (self: {
 12     pname = "project-name";
 13     version = "1.0.0";
 14     src = ./.;
 15     enableSplitObjs = false;
 16     buildTools = [ cabalInstall ];
 17     buildDepends = [
 18       text
 19       mtl
 20       transformers
 21     ];
 22   })
```
When I run `nix-shell` it installs all packages based on `ghc-7.6.3` even though I recenlty updated to the unstable channel where latest is `ghc-7.8.3`.

If I run `nix-env -iA nixpkgs.haskellPackages.ghc` it installs `ghc-7.8.3` as expected.

If I run `nix-env -iA nixpkgs.haskellPackages_ghc783_no_profiling.ghc` it also installs `ghc-7.8.3`.

If I try to change `haskellPackages` in my `default.nix` to `haskellPackages_ghc783_no_profiling` I get an error saying `attribute haskellPackages_ghc783_no_profiling.ghc missing`.

When I updated the system I ran the following commands:
```
nix-channel --update
nix-env -u --always
sudo nixos-rebuild switch
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5289
