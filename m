From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Switch to 1.0
Date: Tue, 12 Mar 2019 11:05:04 +0000
Message-ID: <57414.rc264623974@nixpkgs.nixlore.dev>
In-Reply-To: <57414.rc264463997@nixpkgs.nixlore.dev>
References: <57414@nixpkgs.nixlore.dev> <57414.rc264463997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57414#discussion_r264623974
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -1,40 +1,57 @@
> [...]
> +{ stdenv, fetchFromGitHub, fetchpatch
> +, meson, ninja
> +, pkgconfig, scdoc
> +, wayland, libxkbcommon, pcre, json_c, dbus, libevdev
> +, pango, cairo, libinput, libcap, pam, gdk_pixbuf
> +, wlroots, wayland-protocols
>  , buildDocs ? true
>  }:

I agree with @gnidorah it's probably best to simply drop `buildDocs` for now as it is not that relevant anymore.
