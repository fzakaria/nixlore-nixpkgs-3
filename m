From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty update 0.5.0
Date: Thu, 30 Nov 2017 08:59:50 +0000
Message-ID: <32193.rc154015979@nixpkgs.nixlore.dev>
In-Reply-To: <32193.patch.b5aaa67d7183@nixpkgs.nixlore.dev>
References: <32193@nixpkgs.nixlore.dev> <32193.patch.b5aaa67d7183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32193#discussion_r154015979
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -1,19 +1,19 @@
> -{ stdenv, fetchFromGitHub, pkgs, python3Packages, glfw, libunistring, glew, fontconfig, zlib, pkgconfig, ncurses, imagemagick, makeWrapper }:
> +{ stdenv, fetchFromGitHub, pkgs, python3Packages, glfw, libunistring, harfbuzz, fontconfig, zlib, pkgconfig, ncurses, imagemagick, makeWrapper, xsel, libstartup_notification }:

You do not seem to be using `xsel` anywhere. You will want to replace it [here](https://github.com/kovidgoyal/kitty/blob/8cad6ae9d6a26efcdc26f9d9338cb034a9027e32/kitty/utils.py#L180) with the full path or add it to PATH in the `installPhase`.

Same for `libstartup_notification`, replace `find_library` in https://github.com/kovidgoyal/kitty/blob/8cad6ae9d6a26efcdc26f9d9338cb034a9027e32/kitty/utils.py#L240 with `LoadLibrary('${libstartup_notification}/lib/libstartup-notification-1.so')` or something.
