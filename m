From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Sun, 09 Oct 2016 07:33:07 +0000
Message-ID: <18868.rc82516837@nixpkgs.nixlore.dev>
In-Reply-To: <18868.patch.98895f5b6765@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.patch.98895f5b6765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r82516837
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
> @@ -0,0 +1,103 @@
> +{stdenv, fetchurl, dpkg, patchelf, openssl, xorg
> +, glib, mesa, libpulseaudio, zlib, dbus, fontconfig, freetype
> +, gtk2, pango, atk, cairo, gdk_pixbuf, jasper, xkeyboardconfig
> +, makeWrapper , makeDesktopItem, python, pythonPackages}:
> +let

If you want to support restrict platforms, you can add this line:

`assert stdenv.system == "i686-linux" || stdenv.system == "x86_64-linux";`
