From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Sun, 28 Apr 2019 18:34:14 +0000
Message-ID: <60198.rc279206704@nixpkgs.nixlore.dev>
In-Reply-To: <60198.patch.b85ccbac5473@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.patch.b85ccbac5473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r279206704
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/ttf-bitstream-vera/default.nix b/pkgs/data/fonts/ttf-bitstream-vera/default.nix
> @@ -1,9 +1,9 @@
> [...]
> +{ stdenv, fetchzip, gnome3 }:
>  
> -fetchzip {
> +fetchzip rec {
>    name = "ttf-bitstream-vera-1.10";
>  
> -  url = mirror://gnome/sources/ttf-bitstream-vera/1.10/ttf-bitstream-vera-1.10.tar.bz2;
> +  url = "mirror://gnome/sources/ttf-bitstream-vera/${stdenv.lib.versions.majorMinor version}/${name}.tar.bz2";

Eval error here because `version` does not exist.

You'll need to use `pname` and `version` above.
