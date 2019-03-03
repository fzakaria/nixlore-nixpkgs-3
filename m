From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udiskie: fix build
Date: Sun, 03 Mar 2019 23:06:40 +0000
Message-ID: <56783.rc261893179@nixpkgs.nixlore.dev>
In-Reply-To: <56783.rc261887048@nixpkgs.nixlore.dev>
References: <56783@nixpkgs.nixlore.dev> <56783.rc261887048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56783#discussion_r261893179
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/udiskie/default.nix b/pkgs/applications/misc/udiskie/default.nix
> @@ -18,16 +15,27 @@ buildPythonApplication rec {
> [...]
> +    gobject-introspection
>      wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    hicolor-icon-theme
>      librsvg              # required for loading svg icons (udiskie uses svg icons)
> +    gobject-introspection

That yields
```
$ udiskie -t &
Typelib for 'libnotify' is not available. Possible causes include:
	- libnotify is not installed
	- the typelib is provided by a separate package
	- libnotify was built with introspection disabled

Starting udiskie without notifications.
Typelib for 'Gtk 3.0' is not available. Possible causes include:
	- GTK3 is not installed
	- the typelib is provided by a separate package
	- GTK3 was built with introspection disabled
Starting udiskie without tray icon.
```
That's why I put it in both.
