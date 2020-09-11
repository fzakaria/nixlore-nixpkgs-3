From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] realsense + examples + udev rules
Date: Fri, 11 Sep 2020 09:20:30 +0000
Message-ID: <87503.rc486899164@nixpkgs.nixlore.dev>
In-Reply-To: <87503.patch.8ae6d91e17a0@nixpkgs.nixlore.dev>
References: <87503@nixpkgs.nixlore.dev> <87503.patch.8ae6d91e17a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87503#discussion_r486899164
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -13,17 +28,33 @@ stdenv.mkDerivation rec {
> [...]
> +  udev_bins_path=$out/udev-bins
> +  mkdir -p $udev_bins_path
> +  cp -ra config/{usb-R200-in,usb-R200-in_udev} $udev_bins_path
> +  sed -i 's@/bin/bash@/bin/sh@' $udev_bins_path/*
> +  chmod +x $udev_bins_path/*
> +  cp config/99-realsense-libusb.rules $out/lib/udev/rules.d/99-realsense-libusb.rules
> +  sed -i -e "s@/usr/local/bin/\\(usb-R200-in_udev\\|usb-R200-in\\)@$udev_bins_path/\\1@" -e "s@/bin/sh@$(type -p sh)@" $udev_bins_path/* $out/lib/udev/rules.d/99-realsense-libusb.rules
> +  '';

This is good. Please open an issue upstream, fix indentation, and link in a comment here to the issue upstream.
