From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Discord: add patch for discord.
Date: Wed, 06 Mar 2019 21:55:36 +0000
Message-ID: <56954.rc263152993@nixpkgs.nixlore.dev>
In-Reply-To: <56954.rc262983393@nixpkgs.nixlore.dev>
References: <56954@nixpkgs.nixlore.dev> <56954.rc262983393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56954#discussion_r263152993
X-GitHub-Login: matthewbauer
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

Yeah, icon is not supposed to be a full path but many places do that anyway. You should be able to add the /share directory to XDG_DATA_DIRS. Here's someone who looks like they got it to work:

https://www.reddit.com/r/Crostini/comments/9lazhn/environment_variables_for_launcher_applications/e769u4y/

As an aside, it would be great to have someone document using Nixpkgs with Crostini on the wiki: https://nixos.wiki
