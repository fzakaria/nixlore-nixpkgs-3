From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gradle2nix: init
Date: Fri, 17 Jan 2020 08:59:43 +0000
Message-ID: <77422.rc367828405@nixpkgs.nixlore.dev>
In-Reply-To: <77422.patch.0e3502afa406@nixpkgs.nixlore.dev>
References: <77422@nixpkgs.nixlore.dev> <77422.patch.0e3502afa406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77422#discussion_r367828405
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shattered-pixel-dungeon/default.nix b/pkgs/games/shattered-pixel-dungeon/default.nix
> @@ -20,50 +11,30 @@ let
> [...]
> -    outputHash = "1k0v5scadw9ziq4dw2rckmh8x2xlmxslfsxmpw79zg78n3hvwhf1";
> +  desktopItem = makeDesktopItem {
> +    name = pname;
> +    exec = "$out/bin/shattered-pixel-dungeon";
> +    icon = "shattered-pixel-dungeon";
> +    comment = meta.description;
> +    desktopName = "Shattered Pixel Dungeon";
> +    genericName = "Dungeon Game";

The specific genre is `Roguelike`, but I'm being pedantic
