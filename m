From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Fri, 11 Aug 2017 01:14:47 +0000
Message-ID: <28053.rc132604118@nixpkgs.nixlore.dev>
In-Reply-To: <28053.patch.b73e3b6095e5@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.patch.b73e3b6095e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r132604118
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.24/core/gnome-shell/default.nix b/pkgs/desktops/gnome-3/3.24/core/gnome-shell/default.nix
> @@ -28,7 +28,7 @@ in stdenv.mkDerivation rec {
>        libgweather # not declared at build time, but typelib is needed at runtime
>        gnome3.gnome-clocks # schemas needed
>        at_spi2_core upower ibus gnome_desktop telepathy_logger gnome3.gnome_settings_daemon
> -      pythonEnv gobjectIntrospection (stdenv.lib.getLib dconf) ];
> +      pythonEnv gobjectIntrospection dconf ];

This does not look like it was merged properly. It is actually reverting the changes I made in the gsettings PR.
