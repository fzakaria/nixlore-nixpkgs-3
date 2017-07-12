From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome: Fix the issue `Using the 'memory' GSettings backend issue`
Date: Wed, 12 Jul 2017 15:23:07 +0000
Message-ID: <26113.rc126986250@nixpkgs.nixlore.dev>
In-Reply-To: <26113.patch.2c4a313f9834@nixpkgs.nixlore.dev>
References: <26113@nixpkgs.nixlore.dev> <26113.patch.2c4a313f9834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26113#discussion_r126986250
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.22/core/gnome-control-center/default.nix b/pkgs/desktops/gnome-3/3.22/core/gnome-control-center/default.nix
> @@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
>        accountsservice libkrb5 networkmanagerapplet libwacom samba libnotify libxkbfile
>        shared_mime_info icu libtool docbook_xsl docbook_xsl_ns gnome3.grilo
>        gdk_pixbuf gnome3.defaultIconTheme librsvg clutter clutter_gtk
> -      gnome3.vino udev libcanberra_gtk3 libgudev
> +      gnome3.dconf gnome3.vino udev libcanberra_gtk3 libgudev
>        networkmanager modemmanager makeWrapper gnome3.gnome-bluetooth grilo tracker ];

`makeWrapper` has to be replaced with `wrapGAppsHook` for control center to work.
