From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 13:31:51 +0000
Message-ID: <32866.rc158023275@nixpkgs.nixlore.dev>
In-Reply-To: <32866.rc158020069@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev> <32866.rc158020069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#discussion_r158023275
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/orca/default.nix b/pkgs/applications/misc/orca/default.nix
> @@ -0,0 +1,68 @@
> +{ stdenv, lib, pkgconfig, fetchurl, buildPythonApplication
> +, autoreconfHook, wrapGAppsHook
> +, intltool, yelp_tools, itstool, libxmlxx3
> +, python, pygobject3, gtk3, gnome3
> +, at_spi2_atk, at_spi2_core, pyatspi, dbus, dbus-python, pyxdg
> +, louis ? null

louis or liblouis is a requirement to support braille, but it doesn't exist yet in nixpkgs (or I couldn't find it). One of the reasons it's WIP.
