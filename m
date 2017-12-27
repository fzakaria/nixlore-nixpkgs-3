From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] way-cooler: 0.6.2 -> 0.7.0
Date: Wed, 27 Dec 2017 13:12:44 +0000
Message-ID: <33044.rc158811583@nixpkgs.nixlore.dev>
In-Reply-To: <33044.patch.411435b3fabf@nixpkgs.nixlore.dev>
References: <33044@nixpkgs.nixlore.dev> <33044.patch.411435b3fabf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33044#discussion_r158811583
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/way-cooler/default.nix b/pkgs/applications/window-managers/way-cooler/default.nix
> @@ -9,65 +9,62 @@ let
> [...]
>  
> -    way-cooler = attrs: { buildInputs = [ wlc cairo libxkbcommon fakegit ]; };
> +    way-cooler = attrs: { buildInputs = [ wlc cairo libxkbcommon fakegit gdk_pixbuf lua5_3 ]; };
>      dbus = attrs: { buildInputs = [ pkgconfig dbus_libs ]; };
>      gobject-sys = attrs: { buildInputs = [ dbus_glib ]; };
> +    gio-sys = attrs: { buildInputs = [ dbus_glib ]; };
> +    gdk-pixbuf-sys = attrs: { buildInputs = [ dbus_glib ]; };
> +    gdk-pixbuf = attrs: { buildInputs = [ dbus_glib gdk_pixbuf ]; };

Is it a good idea to specify this in `default-crate-overrides.nix` instead?
