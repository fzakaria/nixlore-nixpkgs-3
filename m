From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override haskellPackages.cairo
Date: Tue, 31 Oct 2017 18:19:47 +0000
Message-ID: <30529.c340855850@nixpkgs.nixlore.dev>
In-Reply-To: <30529@nixpkgs.nixlore.dev>
References: <30529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30529#issuecomment-340855850
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that I needed to use `overrideDerivation` on the existing `cairo`:
```nix
let
  overlay = self: super: {
    all-cabal-hashes = super.fetchFromGitHub {
      owner  = "commercialhaskell";
      repo   = "all-cabal-hashes";
      rev    = "a7e38c265b7927a921fbc06b977c1e254cb3142b";
      sha256 = "0n4703mbfdgwnmy5cbzahgg0vmqpin25aafcf30fyl49gbzyjr6g";
    };
  };
in {nixpkgs ? import <nixpkgs> { overlays = [ overlay ]; }}:
let
  lib = nixpkgs.haskell.lib;
  haskellPackages = nixpkgs.haskell.packages.ghc821.override {
    overrides = self: super: {
      gtk2hs-buildtools = super.callHackage "gtk2hs-buildtools" "0.13.3.0" {};
      cairo             = nixpkgs.lib.overrideDerivation super.cairo (drv: {
        src = let
          repo = nixpkgs.fetchFromGitHub {
            owner  = "gtk2hs";
            repo   = "gtk2hs";
            rev    = "f066503df2c6d8d57e06630615d2097741d09d39";
            sha256 = "1drqwz5ry8i9sv34kkywl5hj0p4yffbjgzb5fgpp4dzdgfxl0cqk";
          };
        in "${repo}/cairo";
      });
    };
  };
in (haskellPackages.ghcWithPackages (p: [ p.cairo ]))
```
