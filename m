From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome2.libglade: make python2 build optional
Date: Tue, 27 Aug 2019 22:41:50 +0000
Message-ID: <67589.rc318326771@nixpkgs.nixlore.dev>
In-Reply-To: <67589.patch.d15019d43919@nixpkgs.nixlore.dev>
References: <67589@nixpkgs.nixlore.dev> <67589.patch.d15019d43919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67589#discussion_r318326771
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/platform/libglade/default.nix b/pkgs/desktops/gnome-2/platform/libglade/default.nix
> @@ -1,4 +1,6 @@
> -{stdenv, fetchurl, pkgconfig, gtk2, libxml2, python, gettext}:
> +{ stdenv, fetchurl, pkgconfig, gtk2, libxml2, python2 ? null, withLibglade ? false, gettext }:
> +
> +assert withLibglade -> python2 != null;

`withLibglade` seems confusing since this is libglade. how about `withPython2`? or use the name of the tool it provides.
