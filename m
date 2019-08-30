From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: fix missing app icon and name when running under Wayland
Date: Fri, 30 Aug 2019 16:21:04 +0000
Message-ID: <67732.rc319584858@nixpkgs.nixlore.dev>
In-Reply-To: <67732.patch.58cba198a4bd@nixpkgs.nixlore.dev>
References: <67732@nixpkgs.nixlore.dev> <67732.patch.58cba198a4bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67732#discussion_r319584858
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -1,6 +1,6 @@
> -{ stdenv, mkDerivation, fetchurl, cmake, ninja, coin3d, xercesc, ode, eigen, qt5, opencascade-occt, gts
> -, hdf5, vtk, medfile, zlib, python3Packages, swig, gfortran, libXmu
> -, soqt, libf2c, libGLU, makeWrapper, pkgconfig
> +{ stdenv, mkDerivation, fetchurl, fetchpatch, cmake, ninja, coin3d, xercesc, ode
> +, eigen, qt5, opencascade-occt, gts, hdf5, vtk, medfile, zlib, python3Packages

This expression shouldn't reference `qt5` and instead reference all the attributes within that set directly as they're in scope.
