From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Freeciv
Date: Wed, 28 Dec 2016 20:51:14 +0000
Message-ID: <21479.rc94076082@nixpkgs.nixlore.dev>
In-Reply-To: <21479.patch.00c46ecd74ee@nixpkgs.nixlore.dev>
References: <21479@nixpkgs.nixlore.dev> <21479.patch.00c46ecd74ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21479#discussion_r94076082
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freeciv/default.nix b/pkgs/games/freeciv/default.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchurl, zlib, bzip2, pkgconfig, curl, lzma, gettext
>  , sdlClient ? true, SDL, SDL_mixer, SDL_image, SDL_ttf, SDL_gfx, freetype, fluidsynth
>  , gtkClient ? false, gtk2
> -, server ? true, readline }:
> +, server ? true, enable_sqlite ? true, readline, sqlite }:

This needs renaming because of code style (we use camelBack case for flags, e.g. `enableSqlite`). I can do it myself if you are okay with `enableSqlite` -- are you?
