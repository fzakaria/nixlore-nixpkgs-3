From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Sat, 01 Oct 2016 10:16:54 +0000
Message-ID: <18868.rc81447753@nixpkgs.nixlore.dev>
In-Reply-To: <18868.patch.98895f5b6765@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.patch.98895f5b6765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r81447753
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
> @@ -0,0 +1,86 @@
> +{stdenv, fetchurl, dpkg, patchelf, openssl, xorg
> +, glib, mesa, libpulseaudio, zlib, dbus, fontconfig, freetype
> +, gtk2, pango, atk, cairo, gdk_pixbuf, jasper, xkeyboardconfig
> +, makeWrapper , makeDesktopItem, python}:
> +let
> +  data = import ./data.nix;
> +  # used of both wrappers and libpath
> +  uselibs = with xorg; [

You're using `uselibs` only to create `libPath`. Can you just merge both?
