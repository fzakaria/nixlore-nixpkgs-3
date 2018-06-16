From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snes9x-gtk: 1.54.1 -> 1.56.1
Date: Sat, 16 Jun 2018 01:02:40 +0000
Message-ID: <42085.rc195889084@nixpkgs.nixlore.dev>
In-Reply-To: <42085.rc195888701@nixpkgs.nixlore.dev>
References: <42085@nixpkgs.nixlore.dev> <42085.rc195888701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42085#discussion_r195889084
X-GitHub-Login: lukateras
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

Maybe something like this? https://gist.github.com/yegortimoshenko/f91dae4987dbae252d0112ce1df1e2ad

I think most packages in the tree follow this order because it's one in which things are used: first, `src` is unpacked, then build input PATH is set, then phases are called, etc.
