From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchwork: Init at 3.10.1
Date: Sat, 08 Sep 2018 01:13:31 +0000
Message-ID: <46062.rc216115912@nixpkgs.nixlore.dev>
In-Reply-To: <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
References: <46062@nixpkgs.nixlore.dev> <46062.patch.f02c38ce30ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46062#discussion_r216115912
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/scuttlebutt/patchwork/default.nix b/pkgs/applications/networking/scuttlebutt/patchwork/default.nix
> @@ -0,0 +1,107 @@
> +{ stdenv, lib, fetchurl, glibc, zlib, fuse, cairo, atk,
> +  pythonPackages, p7zip, udev, dbus, gtk3, pango,
> +  gdk_pixbuf, glib, libX11, libXScrnSaver, libXcomposite, libXcursor,
> +  libXdamage, libXext, libXfixes, libXi, libXrandr, libXrender, libXtst,
> +  libxcb, gnome2, nss, nspr, alsaLib, cups, fontconfig, expat, makeDesktopItem}:
> +
> +let
> +  rpath = lib.makeLibraryPath [

Is it possible to leave a reminder, for future contributors, as to how you figured out this list? Sometimes it's brute-force, sometimes it's a clever trick. Not strictly necessary, but a helpful note for future contributors (even future you!).
