From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion in Haskell overlays for some packages
Date: Sun, 30 May 2021 03:14:27 +0000
Message-ID: <83098.c850932741@nixpkgs.nixlore.dev>
In-Reply-To: <83098@nixpkgs.nixlore.dev>
References: <83098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83098#issuecomment-850932741
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is the same issue, but on this infinite recursion in a haskell overlay note, does anybody see anything wrong with this overlay code — specifically the `callHackage` lines — that would lead to infinite recursion?

  Expand to see code
```nix
{
  description = "hakyll-nix-template";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    flake-utils = {
      url = "github:numtide/flake-utils";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @
  { self
  , flake-utils
  , nixpkgs
  }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        haskellCompiler = "ghc8104";
        hakyllFlags = [ "-f" "watchServer" "-f" "previewServer" ];

        hakyllOverlay = final: prev:
          let
            inherit (final.lib.trivial) flip pipe;
            inherit (final.haskell.lib) appendPatch appendConfigureFlags dontCheck;
          in {
            haskellPackages = prev.haskell.packages.${haskellCompiler}.override {
              overrides = hpFinal: hpPrev: {
                hakyll =
                  pipe
                    hpPrev.hakyll
                    [
                      (flip appendPatch ./hakyll.patch)
                      (flip appendConfigureFlags hakyllFlags)
                    ];

                # when hakyll is marked as broken in nixpkgs
                # because of version issues, fix them here:
                cryptonite = dontCheck (hpFinal.callHackage "cryptonite" "0.27" { });
                optparse-applicative = dontCheck (hpFinal.callHackage "optparse-applicative" "0.15.1.0" { });
              };
            };
        };

        overlays = [ hakyllOverlay ];
        config = { allowBroken = true; };
        pkgs = import nixpkgs { inherit system config overlays; };

      in {
        devShell = pkgs.mkShell {
          buildInputs = [
            pkgs.haskellPackages.hakyll
          ];
        };
      }
    );
}

```
