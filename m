From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dwarf Fortress refactors
Date: Fri, 06 Jul 2018 09:30:19 +0000
Message-ID: <43085.rc200599463@nixpkgs.nixlore.dev>
In-Reply-To: <43085.patch.530427c7abc7@nixpkgs.nixlore.dev>
References: <43085@nixpkgs.nixlore.dev> <43085.patch.530427c7abc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43085#discussion_r200599463
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/game.nix b/pkgs/games/dwarf-fortress/game.nix
> @@ -3,36 +3,42 @@
> [...]
> +    "i686-darwin" = "osx32";
>    };
>  
> +  dfVersionTriple = splitString "." dfVersion;
> +  baseVersion = elemAt dfVersionTriple 1;
> +  patchVersion = elemAt dfVersionTriple 2;
> +
> +  games = fromJSON (readFile ./game.json);

`builtins.fromJSON` to fix eval
