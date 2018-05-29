From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminus: gnome2 cleanup
Date: Tue, 29 May 2018 12:13:40 +0000
Message-ID: <41173.rc191400260@nixpkgs.nixlore.dev>
In-Reply-To: <41173.patch.ca2b21321cd4@nixpkgs.nixlore.dev>
References: <41173@nixpkgs.nixlore.dev> <41173.patch.ca2b21321cd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41173#discussion_r191400260
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminus/default.nix b/pkgs/applications/misc/terminus/default.nix
> @@ -1,14 +1,14 @@
> [...]
>  , libxcb, makeWrapper, nodejs
> -, GConf, nss, nspr, alsaLib, cups, expat, libudev, libpulseaudio }:
> +, nss, nspr, alsaLib, cups, expat, libudev, libpulseaudio }:
>  
>  let
>    libPath = stdenv.lib.makeLibraryPath [
> -    stdenv.cc.cc gtk2 atk glib pango gdk_pixbuf cairo freetype fontconfig dbus
> +    stdenv.cc.cc gnome3.gtk2 atk glib pango gdk_pixbuf cairo freetype fontconfig dbus

Use top-level gtk2.
