From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gnome-latex: init at 3.28.1
Date: Thu, 21 Jun 2018 14:03:40 +0000
Message-ID: <42325.rc197144961@nixpkgs.nixlore.dev>
In-Reply-To: <42325.rc197100847@nixpkgs.nixlore.dev>
References: <42325@nixpkgs.nixlore.dev> <42325.rc197100847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42325#discussion_r197144961
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amtk/default.nix b/pkgs/development/libraries/amtk/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, autoconf, autoconf-archive, automake, intltool, gnome2, pkgconfig
> +, libtool, gobjectIntrospection, gnome3 }:
> +let
> +  version = "4.99.1";
> +in stdenv.mkDerivation {
> +  name = "amtk-${version}";
> +  src = fetchTarball {
> +    url = "https://gitlab.gnome.org/GNOME/amtk/-/archive/${version}/amtk-${version}.tar.bz2";

Also sorry about misinformation, we now have `stdenv.lib.versions.majorMinor` which should be preferred.
