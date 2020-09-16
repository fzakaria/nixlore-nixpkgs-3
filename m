From: "JBetz" <JBetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion in Haskell overlays for some packages
Date: Wed, 16 Sep 2020 20:15:06 +0000
Message-ID: <83098.c693641212@nixpkgs.nixlore.dev>
In-Reply-To: <83098@nixpkgs.nixlore.dev>
References: <83098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83098#issuecomment-693641212
X-GitHub-Login: JBetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should also be able to workaround this by creating a separate namespace for your overridden Haskell package set, so that `cabal2nix` can use the old one while your stuff uses the new one.

E.g.,
```nix
let
  config = {
    packageOverrides = pkgs: rec {
      overriddenHaskellPackages = pkgs.haskellPackages.override rec {
        overrides = new: old: rec {
          semigroups = new.callCabal2nix "semigroups" (pkgs.fetchFromGitHub
            {
              owner = "ekmett";
              repo = "semigroups";
              rev = "2c662cd60b49927d1ac76c657bc0bf0350869386";
              sha256 = "18hm4sykwf89z63299drq23ybl8qm5zbcs5a35bcviqcxkayq6c4";
            }) {};
        };
      };
    };
  };
  pkgs = import <nixpkgs> { inherit config; };
in
  pkgs.mkShell {
    inputsFrom = [
      pkgs.overiddenHaskellPackages.semigroups
    ];
  }
```
If you replace `overridenHaskellPackages` with `haskellPackages` it will throw the infinite recursion error just like the example.
