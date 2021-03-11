From: "plredmond" <plredmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion in Haskell overlays for some packages
Date: Thu, 11 Mar 2021 05:42:46 +0000
Message-ID: <83098.c796472572@nixpkgs.nixlore.dev>
In-Reply-To: <83098@nixpkgs.nixlore.dev>
References: <83098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83098#issuecomment-796472572
X-GitHub-Login: plredmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around this issue by adding the following overlay *before* my overlay which performs haskellPackages overrides. This overlay does what @cdepillabout suggested above https://github.com/NixOS/nixpkgs/issues/83098#issuecomment-602132784.
```nix
(self: super: {
  cabal2nix-unwrapped = super.haskell.lib.justStaticExecutables
    (super.haskell.lib.generateOptparseApplicativeCompletion "cabal2nix" super.haskell.packages."ghc882".cabal2nix);
})
```
example of use
```nix
let
  nixpkgs = import <nixpkgs> {
    overlays = [

      # build cabal2nix with a different package set as suggested by https://github.com/NixOS/nixpkgs/issues/83098#issuecomment-602132784
      (self: super: {
        cabal2nix-unwrapped = super.haskell.lib.justStaticExecutables
          (super.haskell.lib.generateOptparseApplicativeCompletion "cabal2nix" super.haskell.packages."ghc882".cabal2nix);
      })

      # # overide some core dependency and call our own project
      # ## 1) haskellPackages.extend
      # (self: super: {
      #   haskellPackages = super.haskellPackages.extend (selfH: superH: {
      #     memory = selfH.callHackage "memory" "0.15.0" { };
      #     foo = super.haskellPackages.callCabal2nix "foo" ./. { };
      #   });
      # })

      # # overide some core dependency and call our own project
      # ## 2) haskellPackages.override
      # (self: super: {
      #   haskellPackages = super.haskellPackages.override (old: {
      #     overrides = selfH: superH: {
      #       memory = selfH.callHackage "memory" "0.15.0" { };
      #       foo = super.haskellPackages.callCabal2nix "foo" ./. { };
      #     };
      #   });
      # })

      # # overide some core dependency and call our own project
      # ## 3) haskell.packages.ghc8101.override moved to haskellPackages
      # (self: super: {
      #   haskellPackages = super.haskell.packages.ghc8101.override (old: {
      #     overrides = selfH: superH: {
      #       memory = selfH.callHackage "memory" "0.15.0" { };
      #       foo = super.haskellPackages.callCabal2nix "foo" ./. { };
      #     };
      #   });
      # })

    ];
  };
in
nixpkgs.haskellPackages.foo
```
