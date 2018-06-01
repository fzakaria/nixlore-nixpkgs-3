From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: add support for python plugin
Date: Fri, 01 Jun 2018 19:01:49 +0000
Message-ID: <41357.rc192487793@nixpkgs.nixlore.dev>
In-Reply-To: <41357.patch.e01a2dec8be0@nixpkgs.nixlore.dev>
References: <41357@nixpkgs.nixlore.dev> <41357.patch.e01a2dec8be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41357#discussion_r192487793
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
> @@ -1,7 +1,7 @@
> -{ fetchurl, stdenv, wrapGAppsHook
> +{ fetchurl, stdenv, wrapGAppsHook, autoreconfHook
>  , curl, dbus, dbus-glib, enchant, gtk2, gnutls, gnupg, gpgme, hicolor-icon-theme
>  , libarchive, libcanberra-gtk2, libetpan, libnotify, libsoup, libxml2, networkmanager
> -, openldap , perl, pkgconfig, poppler, python, shared-mime-info, webkitgtk24x-gtk2
> +, openldap, perl, pkgconfig, poppler, python2Packages, shared-mime-info, webkitgtk24x-gtk2

`python2Packages` is the same as `python.pkgs`, please use `python` for Python and `python.pkgs` instead of `python2Packages`.
