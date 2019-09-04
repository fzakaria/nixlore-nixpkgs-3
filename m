From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Support socket activated session dbus
Date: Wed, 04 Sep 2019 17:20:55 +0000
Message-ID: <67942.rc320878774@nixpkgs.nixlore.dev>
In-Reply-To: <67942.rc319936607@nixpkgs.nixlore.dev>
References: <67942@nixpkgs.nixlore.dev> <67942.rc319936607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67942#discussion_r320878774
X-GitHub-Login: jtojnar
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

Do we need to add that to every package that contains user services?
