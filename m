From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Switch to 1.0
Date: Tue, 12 Mar 2019 07:58:39 +0000
Message-ID: <57414.rc264555738@nixpkgs.nixlore.dev>
In-Reply-To: <57414.rc264463997@nixpkgs.nixlore.dev>
References: <57414@nixpkgs.nixlore.dev> <57414.rc264463997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57414#discussion_r264555738
X-GitHub-Login: L-as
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

That's because sway uses scdoc now instead of asciidoc.
