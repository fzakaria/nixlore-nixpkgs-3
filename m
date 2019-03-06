From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Discord: add patch for discord.
Date: Wed, 06 Mar 2019 15:10:05 +0000
Message-ID: <56954.rc262983393@nixpkgs.nixlore.dev>
In-Reply-To: <56954.patch.e6310400cde6@nixpkgs.nixlore.dev>
References: <56954@nixpkgs.nixlore.dev> <56954.patch.e6310400cde6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56954#discussion_r262983393
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -43,13 +44,15 @@ stdenv.mkDerivation rec {
> [...]
>          '';
>  
>      desktopItem = makeDesktopItem {
>        name = pname;
> -      exec = "Discord";
> -      icon = pname;
> +      exec = "@out@/bin/Discord";
> +      icon = "@out@/share/pixmaps/discord.png";

Setting the icon with an absolute path is going to break custom icons in themes.
