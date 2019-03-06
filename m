From: "moredhel" <moredhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Discord: add patch for discord.
Date: Wed, 06 Mar 2019 15:23:30 +0000
Message-ID: <56954.rc262990371@nixpkgs.nixlore.dev>
In-Reply-To: <56954.rc262983393@nixpkgs.nixlore.dev>
References: <56954@nixpkgs.nixlore.dev> <56954.rc262983393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56954#discussion_r262990371
X-GitHub-Login: moredhel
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

Ah damn, it currently only works like this in ChromeOs.

I believe the Slack package we use the default pixmap.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/slack/default.nix#L91

I'm not sure if this is just something that was missed though.
If this is the case, then I may start a downstream library with the desktopfiles patched to work in Crostini.
