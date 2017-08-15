From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Tue, 15 Aug 2017 21:21:44 +0000
Message-ID: <28053.rc133307106@nixpkgs.nixlore.dev>
In-Reply-To: <28053.rc133302663@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.rc133302663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r133307106
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.24/core/gnome-settings-daemon/default.nix b/pkgs/desktops/gnome-3/3.24/core/gnome-settings-daemon/default.nix
> @@ -11,11 +11,15 @@ stdenv.mkDerivation rec {
> [...]
> -      libnotify gnome_desktop lcms2 libXtst libxkbfile libpulseaudio
> +      dconf libnotify gnome_desktop lcms2 libXtst libxkbfile libpulseaudio
>        libcanberra_gtk3 upower colord libgweather xkeyboard_config
>        polkit geocode_glib geoclue2 librsvg xf86_input_wacom udev libgudev libwacom libxslt
>        libtool docbook_xsl docbook_xsl_ns wrapGAppsHook gnome_themes_standard ];
>  
> +  preFixup = with gnome3; ''
> +    gappsWrapperArgs+=(--prefix GIO_EXTRA_MODULES : "${dconf}/lib/gio/modules")

The `${dconf}/lib/gio/modules` directory does not exist, it is a part of `dconf.lib`. Moreover, the correct directory is part of `gappsWrapperArgs` by default. For those reasons, it should be irrelevant.
