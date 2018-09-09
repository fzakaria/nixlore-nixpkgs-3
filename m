From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Sun, 09 Sep 2018 07:34:16 +0000
Message-ID: <43470.rc216150007@nixpkgs.nixlore.dev>
In-Reply-To: <43470.rc202434373@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.rc202434373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r216150007
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/default.nix b/pkgs/games/dwarf-fortress/default.nix
> @@ -24,30 +24,46 @@ let
> [...]
> -      inherit (self) themes;
> -      dwarf-fortress = callPackage ./game.nix { inherit dfVersion; };
> -    };
> +    name = "dwarf-fortress_${lib.replaceStrings ["."] ["_"] dfVersion}"; 
> +    value =
> +      let
> +        # I can't believe this syntax works. Spikes of Nix code indeed...
> +        dwarf-fortress = callPackage ./game.nix {

I've inlined those JSON files. 

Maybe my knowledge of Nix is incomplete, but I think we might be stuck with the `let ... in` syntax here, because of the dependencies between packages?
