From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Thu, 07 Mar 2019 18:47:06 +0000
Message-ID: <57027.rc263517339@nixpkgs.nixlore.dev>
In-Reply-To: <57027.patch.fb5b2ad53fe3@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.patch.fb5b2ad53fe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r263517339
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/tracker/default.nix b/pkgs/desktops/gnome-3/core/tracker/default.nix
> @@ -33,27 +34,19 @@ in stdenv.mkDerivation rec {
> [...]
>    patches = [
> -    # Always generate tracker-sparql.h in time
> -    (fetchurl {
> -      url = https://gitlab.gnome.org/GNOME/tracker/commit/3cbfaa5b374e615098e60eb4430f108b642ebe76.diff;
> -      sha256 = "0smavzvsglpghggrcl8sjflki13nh7pr0jl2yv6ymbf5hr1c4dws";
> +    (substituteAll {
> +      src = ./fix-paths.patch;
> +      glib-dev = glib.dev;

Pretty sure if this isn't a valid bash variable `glib_dev` it won't work.
