From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Switch to 1.0
Date: Tue, 12 Mar 2019 05:12:22 +0000
Message-ID: <57414.rc264523665@nixpkgs.nixlore.dev>
In-Reply-To: <57414.rc264463997@nixpkgs.nixlore.dev>
References: <57414@nixpkgs.nixlore.dev> <57414.rc264463997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57414#discussion_r264523665
X-GitHub-Login: ghost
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

@jtojnar Turning this conditional off helped when I've developed my patch for 0.x branch of sway. Docs were building slow by some reason, postponing test times.
I don't see such issue now, suggest to drop it and always build docs.
