From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox: 0.74 -> svn
Date: Sat, 15 Jul 2017 18:48:41 +0000
Message-ID: <26763.rc127590642@nixpkgs.nixlore.dev>
In-Reply-To: <26763.patch.a78a719e9e20@nixpkgs.nixlore.dev>
References: <26763@nixpkgs.nixlore.dev> <26763.patch.a78a719e9e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26763#discussion_r127590642
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dosbox/default.nix b/pkgs/misc/emulators/dosbox/default.nix
> @@ -1,11 +1,13 @@
> -{ stdenv, fetchurl, SDL, makeDesktopItem, mesa }:
> +{ stdenv, fetchurl, fetchsvn, SDL, SDL_net, SDL_sound, libpng, makeDesktopItem, mesa, autoreconfHook }:
>  
> -stdenv.mkDerivation rec { 
> -  name = "dosbox-0.74";
> +let revision = "4024";
> +in stdenv.mkDerivation rec {
> +  name = "dosbox-0.74-${revision}";

As per the [Nixpkgs manual's Naming Conventions](https://nixos.org/nixpkgs/manual/#sec-package-naming), the name should be `dosbox-unstable-2017-06-19`.
