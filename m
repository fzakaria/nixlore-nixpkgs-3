From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Fri, 13 Jul 2018 19:41:59 +0000
Message-ID: <43470.rc202453741@nixpkgs.nixlore.dev>
In-Reply-To: <43470.rc202433926@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.rc202433926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r202453741
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/default.nix b/pkgs/games/dwarf-fortress/default.nix
> @@ -24,30 +24,46 @@ let
> [...]
>    self = rec {
>      df-hashes = builtins.fromJSON (builtins.readFile ./game.json);
> -    dwarf-fortress = df-games.dwarf-fortress_0_44_11;
> +    dwarf-fortress = df-games.dwarf-fortress_0_44_12;
>  
>      dwarf-fortress-full = callPackage ./lazy-pack.nix { };
>  
> -    dfhack = callPackage ./dfhack {

Yep. If you check their release page, they dropped 0.44.11 support in the `0.44.12-alpha1` release. The base game sometimes changes too much for them to retain backwards compatibility.
