From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rapid-photo-downloader: init at 0.9.9
Date: Sat, 10 Mar 2018 13:51:27 +0000
Message-ID: <36621.rc173622968@nixpkgs.nixlore.dev>
In-Reply-To: <36621.patch.e6f61bb93342@nixpkgs.nixlore.dev>
References: <36621@nixpkgs.nixlore.dev> <36621.patch.e6f61bb93342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36621#discussion_r173622968
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
> @@ -0,0 +1,74 @@
> +{ stdenv, fetchurl, python3Packages
> +, file, intltool, gobjectIntrospection, libgudev
> +, udisks, glib, gnome3, gst_all_1, libnotify
> +, exiv2, exiftool, qt5, gdk_pixbuf
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  name    = "rapid-photo-downloader-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed. Instead, use
```
pname = "rapid-photo-downloader";
```
