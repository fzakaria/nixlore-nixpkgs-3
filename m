From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass: init at 5.3.0
Date: Fri, 23 Sep 2016 14:57:01 +0000
Message-ID: <18868.rc80261524@nixpkgs.nixlore.dev>
In-Reply-To: <18868.rc80235605@nixpkgs.nixlore.dev>
References: <18868@nixpkgs.nixlore.dev> <18868.rc80235605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18868#discussion_r80261524
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
> @@ -0,0 +1,80 @@
> +{stdenv, fetchurl, dpkg, patchelf, openssl, xorg
> +, glib, mesa, libpulseaudio, zlib, dbus, fontconfig, freetype
> +, gtk2, pango, atk, cairo, gdk_pixbuf, jasper, xkeyboardconfig
> +, makeWrapper , makeDesktopItem, ...}:
> +let
> +  data = import ./data.nix;
> +  uselibs = with xorg; [
> +    openssl.out

all out uses have been undone :)
