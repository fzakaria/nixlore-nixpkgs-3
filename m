From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Mon, 02 Sep 2019 12:26:25 +0000
Message-ID: <67942.rc319936607@nixpkgs.nixlore.dev>
In-Reply-To: <67942@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#discussion_r319936607
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-terminal/default.nix b/pkgs/desktops/gnome-3/core/gnome-terminal/default.nix
> @@ -1,6 +1,7 @@
>  { stdenv, fetchurl, pkgconfig, libxml2, gnome3, dconf, nautilus
>  , gtk3, gsettings-desktop-schemas, vte, intltool, which, libuuid, vala
> -, desktop-file-utils, itstool, wrapGAppsHook, hicolor-icon-theme }:
> +, desktop-file-utils, itstool, wrapGAppsHook, hicolor-icon-theme
> +, moveSystemdUserUnitsHook }:

I think `moveSystemdUserUnitsHook` should go into stdenv for Linux targets but that would make this a mass-rebuild.
