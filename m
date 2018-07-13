From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Fri, 13 Jul 2018 18:22:15 +0000
Message-ID: <43470.rc202434803@nixpkgs.nixlore.dev>
In-Reply-To: <43470.patch.213b5457fc0a@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.patch.213b5457fc0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r202434803
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/dfhack/dfhack.json b/pkgs/games/dwarf-fortress/dfhack/dfhack.json
> @@ -0,0 +1,38 @@
> +{
> +  "0.43.05": {

I think it makes sense to avoid the .json and just inline these into dfhack/default.nix file. The main reason for game.json was to make it possible to autogenerate the hashes. With dfhack you should just be able to do nix-prefetch-url since all platforms have the same source.
