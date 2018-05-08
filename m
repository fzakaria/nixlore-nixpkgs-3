From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/83] [WIP] Update wxGTK and use GTK3 version
Date: Tue, 08 May 2018 14:40:53 +0000
Message-ID: <38858.rc186751999@nixpkgs.nixlore.dev>
In-Reply-To: <38858.rc186733660@nixpkgs.nixlore.dev>
References: <38858@nixpkgs.nixlore.dev> <38858.rc186733660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38858#discussion_r186751999
X-GitHub-Login: abbradar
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

I keep forgetting that one, thanks!
