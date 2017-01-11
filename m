From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Anki: Darwin support
Date: Wed, 11 Jan 2017 10:46:19 +0000
Message-ID: <21681.rc95554106@nixpkgs.nixlore.dev>
In-Reply-To: <21681.patch.74b206bce2ae@nixpkgs.nixlore.dev>
References: <21681@nixpkgs.nixlore.dev> <21681.patch.74b206bce2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21681#discussion_r95554106
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
> @@ -4,7 +4,7 @@
>  , libmng, which, mesaSupported, mesa, mesa_glu, openssl, dbus, cups, pkgconfig
>  , libtiff, glib, icu, mysql, postgresql, sqlite, perl, coreutils, libXi
>  , buildMultimedia ? stdenv.isLinux, alsaLib, gstreamer, gst_plugins_base
> -, buildWebkit ? stdenv.isLinux
> +, buildWebkit ? true

Why is this now set to `true`? Seems like a change for any library dependent on qt-4.8. Why not `buildWebkit ? stdenv.isLinux | stdenv.isDarwin`?
