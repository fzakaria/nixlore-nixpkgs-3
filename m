From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package modem-manager-gui
Date: Fri, 26 Oct 2018 04:16:44 +0000
Message-ID: <48959.rc228401387@nixpkgs.nixlore.dev>
In-Reply-To: <48959.patch.6d34e36ed7a9@nixpkgs.nixlore.dev>
References: <48959@nixpkgs.nixlore.dev> <48959.patch.6d34e36ed7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48959#discussion_r228401387
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/modem-manager-gui/default.nix b/pkgs/applications/networking/modem-manager-gui/default.nix
> @@ -0,0 +1,50 @@
> +{ stdenv, buildEnv, pkgconfig, python3, fetchhg, gtk3, glib, gdbm, gtkspell3, itstool, libappindicator-gtk3, perldevelPackages, glibcLocales, meson, ninja }:
> +
> +stdenv.mkDerivation rec {
> +  name = "modem-manager-gui";

`name` is supposed to be `modem-manager-gui-${version}`. At least until https://github.com/NixOS/rfcs/pull/35 is implemented.
