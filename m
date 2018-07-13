From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Fri, 13 Jul 2018 18:25:25 +0000
Message-ID: <43470.rc202435600@nixpkgs.nixlore.dev>
In-Reply-To: <43470.patch.fe847fcc929b@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.patch.fe847fcc929b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r202435600
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
> @@ -39,34 +40,12 @@ let
> [...]
>    };
>  in
>  
>  stdenv.mkDerivation rec {
>    name = "dwarf-fortress-${dwarf-fortress.dfVersion}";
>  
> -  compatible = lib.all (x: assert (x.dfVersion == dwarf-fortress.dfVersion); true) pkgs;
> -

I think there may still be a use for this. Need to hear from other maintainers first on need for it though.
