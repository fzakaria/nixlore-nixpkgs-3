From: "moredhel" <moredhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Discord: add patch for discord.
Date: Thu, 07 Mar 2019 11:16:08 +0000
Message-ID: <56954.rc263338269@nixpkgs.nixlore.dev>
In-Reply-To: <56954.rc262983393@nixpkgs.nixlore.dev>
References: <56954@nixpkgs.nixlore.dev> <56954.rc262983393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56954#discussion_r263338269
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

@matthewbauer I agree, I think it's a good idea to put some docs up regarding running Nix in Crostini. I have put up a very quick page (something that can be worked on and refined as things progress).

I think I need to spend some more time figuring out where Crostini is going with image recognition as there are a few limitations I have come across in this process.

- only supports .png
- can only pick up images in the pixmaps directory (ie. vlc/xterm not supported)
- links to executables should be absolute (although this now works if using the above reddit advice).

I'm not sure what the correct course of action here is, I understand the want for custom themes, so don't want to rule that out, I will play around more with it, and see if I can create a better user-story for using Nix within Crostini (it's already pretty decent tbh).


Link: https://nixos.wiki/wiki/Installing_on_Crostini
