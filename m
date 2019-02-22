From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Fri, 22 Feb 2019 16:43:46 +0000
Message-ID: <56199.rc259421224@nixpkgs.nixlore.dev>
In-Reply-To: <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev> <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#discussion_r259421224
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -1,10 +1,9 @@
>  { stdenv, fetchurl, lib
> -, pkgconfig, intltool, autoreconfHook
> -, file, expat, libdrm, xorg, wayland, wayland-protocols, openssl
> +, pkgconfig, intltool, ninja, meson
> +, file, flex, bison, expat, libdrm, xorg, wayland, wayland-protocols, openssl
>  , llvmPackages, libffi, libomxil-bellagio, libva-minimal
> -, libelf, libvdpau, valgrind-light, python2, python2Packages
> +, libelf, libvdpau, valgrind-light, python3, python3Packages

Use either `python3` with `python3.pkgs` or `python3Packages` with `python3Packages.python`. Mixing the two approaches can lead to incompatibilities.
