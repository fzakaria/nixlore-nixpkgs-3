From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override doesn't compose
Date: Wed, 15 Aug 2018 17:53:01 +0000
Message-ID: <16394.c413280015@nixpkgs.nixlore.dev>
In-Reply-To: <16394@nixpkgs.nixlore.dev>
References: <16394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16394#issuecomment-413280015
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I'm also attempting to compose multiple overrides, is there a solution for this these days? My situation is like the following:
```nix
{ pkgs_old ? import ./pinned-pkgs.nix { }
, compiler ? "ghc843"
}:

let
  overrides1 = new: old: {
    my_new_pkg1 = ...;
    my_new_pkg2 = ...;
  };

  myHaskellPackages = pkgs_old.haskell.packages."${compiler}".override {
    overrides = overrides1;
  };

  brokenHaskellPackages = myHaskellPackages.override {
    overrides = new: old: {
      my_new_pkg2 = pkgs_old.haskell.lib.markBroken old.my_new_pkg1
    };
  };

  config = {
    packageOverrides = pkgs: rec {
      haskellPackages = brokenHaskellPackages;
    };
  };

  nixpkgs = builtins.fromJSON (builtins.readFile ./nixpkgs.json);

in import (pkgs_old.fetchFromGitHub {
  owner = "NixOS";
  repo  = "nixpkgs";
  inherit (nixpkgs) rev sha256;
}) { inherit config; }
```
I can attempt to build `my_new_pkg2`, after which I receive the expected error, but I can't build `my_new_pkg1` (it's missing from the selection path).

The use case is that I'm incrementally developing a large custom Haskell package set. I don't want to have to remove `my_new_pkg2` completely, just quickly and temporarily mark it as broken.
