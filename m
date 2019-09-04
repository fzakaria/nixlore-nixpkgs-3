From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Wed, 04 Sep 2019 18:00:39 +0000
Message-ID: <67942.rc320896574@nixpkgs.nixlore.dev>
In-Reply-To: <67942.rc319936607@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev> <67942.rc319936607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#discussion_r320896574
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

The way this is implemented at the moment yes. But I would like to put `moveSystemdUserUnitsHook` in stdenv so it's automatically applied to all packages. But during the WIP period I'm avoiding changes in stdenv so that I don't have to rebuild the whole world when I'm testing 🙂
