From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseview,pavucontrol-qt: use qt5.mkDerivation
Date: Thu, 25 Jul 2019 16:59:15 +0000
Message-ID: <65366.rc307402401@nixpkgs.nixlore.dev>
In-Reply-To: <65366.patch.92e3c785ce4a@nixpkgs.nixlore.dev>
References: <65366@nixpkgs.nixlore.dev> <65366.patch.92e3c785ce4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65366#discussion_r307402401
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/pulseview/default.nix b/pkgs/applications/science/electronics/pulseview/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchurl, pkgconfig, cmake, glib, boost, libsigrok
>  , libsigrokdecode, libserialport, libzip, udev, libusb1, libftdi1, glibmm
> -, pcre, librevisa, python3, qtbase, qtsvg
> +, pcre, librevisa, python3, qtbase, qtsvg, wrapQtAppsHook
>  }:
>  
>  stdenv.mkDerivation rec {

The preferred way to do this is to import `mkDerivation` (from `qt5`) and use that directly.
