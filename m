From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snes9x-gtk: 1.54.1 -> 1.56.1
Date: Sat, 16 Jun 2018 00:57:33 +0000
Message-ID: <42085.rc195888851@nixpkgs.nixlore.dev>
In-Reply-To: <42085.rc195888701@nixpkgs.nixlore.dev>
References: <42085@nixpkgs.nixlore.dev> <42085.rc195888701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42085#discussion_r195888851
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/snes9x-gtk/default.nix b/pkgs/misc/emulators/snes9x-gtk/default.nix
> @@ -1,35 +1,38 @@
> [...]
> +{ stdenv, fetchFromGitHub, autoreconfHook, intltool, pkgconfig, SDL2, zlib
> +, gtk3, libxml2, libXv, epoxy, minizip, portaudio }:
>  
>  stdenv.mkDerivation rec {
>    name = "snes9x-gtk-${version}";
> -  version = "1.54.1";
> +  version = "1.56.1";
> +  enableParallelBuilding = true;

Did it? I always found them being scattered like that to be less readable.
I'll change it back.
