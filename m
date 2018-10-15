From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dwarf-fortress: Refactor, round 2: let the user pick which version of the lazy pack to install
Date: Mon, 15 Oct 2018 17:19:59 +0000
Message-ID: <43470.rc225249072@nixpkgs.nixlore.dev>
In-Reply-To: <43470.rc225240202@nixpkgs.nixlore.dev>
References: <43470@nixpkgs.nixlore.dev> <43470.rc225240202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43470#discussion_r225249072
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
> @@ -3,14 +3,62 @@
> [...]
>  
> +with lib;
> +
>  let
> -  dfVersion = "0.44.12";
> -  version = "${dfVersion}-r1";
> +  dfhack-releases = {
> +    "0.43.05" = {

I would prefer to have less versions listed here, because it makes the build matrix one has to test rather big.
