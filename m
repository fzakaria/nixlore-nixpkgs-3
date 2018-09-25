From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 2017-05-12 -> 2018-07-13
Date: Tue, 25 Sep 2018 18:03:08 +0000
Message-ID: <43490.rc220296315@nixpkgs.nixlore.dev>
In-Reply-To: <43490.patch.380d404f65ad@nixpkgs.nixlore.dev>
References: <43490@nixpkgs.nixlore.dev> <43490.patch.380d404f65ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43490#discussion_r220296315
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/arc/default.nix b/pkgs/misc/themes/arc/default.nix
> @@ -1,43 +1,55 @@
> [...]
> +{ stdenv, fetchFromGitHub, sassc, autoreconfHook, pkgconfig, gnome3
> +, gnome-themes-standard, gtk-engine-murrine, optipng, inkscape}:
>  
>  let
> -  # treat versions newer than 3.22 as 3.22
> -  gnomeVersion = if stdenv.lib.versionOlder "3.22" gnome3.version then "3.22" else gnome3.version;
> +  # per README: For GNOME 3.24 and 3.26, use --with-gnome=3.22
> +  gnomeVersion = if gnome3.version == "3.24" || gnome3.version == "3.26" then "3.22" else gnome3.version;

Maybe it is better to rely on the automatic detection of the gnome version provided by the package itself. Reading its code reveals it is in fact based on the gtk+ version, obtained with the help of pkg-config (`pkg-config --modversion gtk+-3.0`). It seems that in future release this will be changed.

So I suggest to remove those explicit handling of the gnome version.
