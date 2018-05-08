From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/83] [WIP] Update wxGTK and use GTK3 version
Date: Tue, 08 May 2018 13:50:25 +0000
Message-ID: <38858.rc186733660@nixpkgs.nixlore.dev>
In-Reply-To: <38858.patch.d6584cfe9cdc@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev> <38858.patch.d6584cfe9cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858#discussion_r186733660
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -1,14 +1,16 @@
> [...]
> -  name = "displaycal-3.5.0.0";
> +{ buildPythonPackage, stdenv, fetchurl, pkgconfig
> +, libXext, libXxf86vm, libX11, libXrandr, libXinerama, libXScrnSaver
> +, argyllcms, wxPython, numpy
> +}:
> +
> +buildPythonPackage rec {
> +  name = "DisplayCAL-${version}";

The `name` attribute is added by `buildPython*` and should therefore be removed. Just add `pname` and `version`.
