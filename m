From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad: 4.0.7 -> 5.0.0
Date: Tue, 31 Jul 2018 14:11:56 +0000
Message-ID: <44122.rc206543923@nixpkgs.nixlore.dev>
In-Reply-To: <44122.patch.71b579f9d49e@nixpkgs.nixlore.dev>
References: <44122@nixpkgs.nixlore.dev> <44122.patch.71b579f9d49e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44122#discussion_r206543923
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -1,72 +1,73 @@
> -{ stdenv, fetchurl, cmake, libGLU_combined, wxGTK, zlib, libX11, gettext, glew, cairo, curl, openssl, boost, pkgconfig, doxygen }:
> +{ wxGTK, lib, stdenv, fetchurl, cmake, libGLU_combined, zlib
> +, libX11, gettext, glew, glm, cairo, curl, openssl, boost, pkgconfig
> +, doxygen, pcre, libpthreadstubs, libXdmcp
> +, wrapGAppsHook
> +, oceSupport ? true, opencascade
> +, ngspiceSupport ? true, libngspice
> +, swig, python, pythonPackages

I removed the parameter `scriptingSupport` for simplicity. If somebody really needs, it can be restored.
