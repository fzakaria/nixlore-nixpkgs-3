From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyper: gnome2 cleanup
Date: Tue, 29 May 2018 13:59:54 +0000
Message-ID: <41170.rc191434614@nixpkgs.nixlore.dev>
In-Reply-To: <41170.patch.45b8d076eef2@nixpkgs.nixlore.dev>
References: <41170@nixpkgs.nixlore.dev> <41170.patch.45b8d076eef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41170#discussion_r191434614
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyper/default.nix b/pkgs/applications/misc/hyper/default.nix
> @@ -1,14 +1,14 @@
> [...]
>  , libxcb
> -, GConf, nss, nspr, alsaLib, cups, expat, libudev, libpulseaudio }:
> +, nss, nspr, alsaLib, cups, expat, libudev, libpulseaudio }:
>  
>  let
>    libPath = stdenv.lib.makeLibraryPath [
> -    stdenv.cc.cc gtk2 atk glib pango gdk_pixbuf cairo freetype fontconfig dbus
> +    stdenv.cc.cc gnome3.gtk2 gnome3.gconf atk glib pango gdk_pixbuf cairo freetype fontconfig dbus

`gnome3` now no longer contains `gtk2` https://github.com/NixOS/nixpkgs/pull/41209
