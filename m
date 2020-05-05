From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: fix gtk wrapper
Date: Tue, 05 May 2020 19:45:44 +0000
Message-ID: <86960.rc420363099@nixpkgs.nixlore.dev>
In-Reply-To: <86960.patch.d2ce9cdf4bb3@nixpkgs.nixlore.dev>
References: <86960@nixpkgs.nixlore.dev> <86960.patch.d2ce9cdf4bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86960#discussion_r420363099
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -2,7 +2,7 @@
>  , sway-unwrapped, swaybg
>  , makeWrapper, symlinkJoin, writeShellScriptBin
>  , withBaseWrapper ? true, extraSessionCommands ? "", dbus
> -, withGtkWrapper ? false, wrapGAppsHook, gdk-pixbuf

is sway being built without `gdk-pixbuf` support https://github.com/swaywm/sway/blob/876bc9e44c41661664aceee3cf4585b1586afbd9/meson_options.txt#L7?
You also need `librsvg` https://github.com/swaywm/sway/issues/3559#issuecomment-459989696, if you want svg support.
