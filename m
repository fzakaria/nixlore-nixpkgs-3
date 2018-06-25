From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dwarf-fortress: 0.44.10 -> 0.44.11
Date: Mon, 25 Jun 2018 08:44:31 +0000
Message-ID: <42554.rc197719509@nixpkgs.nixlore.dev>
In-Reply-To: <42554.patch.dcea2110848c@nixpkgs.nixlore.dev>
References: <42554@nixpkgs.nixlore.dev> <42554.patch.dcea2110848c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42554#discussion_r197719509
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
> @@ -41,7 +43,11 @@ in
> [...]
>    name = "dwarf-fortress-${dwarf-fortress-original.dfVersion}";
>  
> -  compatible = lib.all (x: assert (x.dfVersion == dwarf-fortress-original.dfVersion); true) pkgs;
> +  compatible = lib.all (x: x.dfVersion == dwarf-fortress-original.dfVersion) [
> +    dwarf-fortress-original
> +    dwarf-fortress-unfuck
> +    dfhack
> +  ];

Not sure if this is right but it was complaining about not being to find dfVersion in all of the arguments
