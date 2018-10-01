From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adapta-gtk-theme: 3.94.0.132 -> 3.95.0.1
Date: Mon, 01 Oct 2018 20:35:16 +0000
Message-ID: <47610.rc221747819@nixpkgs.nixlore.dev>
In-Reply-To: <47610.rc221729395@nixpkgs.nixlore.dev>
References: <47610@nixpkgs.nixlore.dev> <47610.rc221729395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47610#discussion_r221747819
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/adapta/default.nix b/pkgs/misc/themes/adapta/default.nix
> @@ -1,14 +1,63 @@
> -{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, parallel, sassc, inkscape, libxml2, glib, gdk_pixbuf, librsvg, gtk-engine-murrine, gnome3 }:
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, parallel, sassc, inkscape
> +, libxml2, glib, gdk_pixbuf, librsvg, gtk-engine-murrine, gnome3
>  
> -stdenv.mkDerivation rec {
> +, # Enable Gnome Shell support

BTW, I based this off of existing arg documentation, such as `fetchurl`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/default.nix#L41

I agree that it looks odd.
