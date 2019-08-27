From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome2.libglade: make python2 build optional
Date: Tue, 27 Aug 2019 23:31:56 +0000
Message-ID: <67589.rc318338664@nixpkgs.nixlore.dev>
In-Reply-To: <67589.rc318326771@nixpkgs.nixlore.dev>
References: <67589@nixpkgs.nixlore.dev> <67589.rc318326771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67589#discussion_r318338664
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/platform/libglade/default.nix b/pkgs/desktops/gnome-2/platform/libglade/default.nix
> @@ -1,4 +1,6 @@
> -{stdenv, fetchurl, pkgconfig, gtk2, libxml2, python, gettext}:
> +{ stdenv, fetchurl, pkgconfig, gtk2, libxml2, python2 ? null, withLibglade ? false, gettext }:
> +
> +assert withLibglade -> python2 != null;

Oof.... without a brainfart of mine that should've been `withLibgladeConvert` to optionally enable that tool :sweat_smile: 

Will change the PR accordingly :)
