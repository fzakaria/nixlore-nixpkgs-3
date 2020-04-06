From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] guvcview: fix gsettings filechooser errors
Date: Mon, 06 Apr 2020 09:28:33 +0000
Message-ID: <84449.rc403951280@nixpkgs.nixlore.dev>
In-Reply-To: <84449.rc403892632@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev> <84449.rc403892632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449#discussion_r403951280
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/guvcview/default.nix b/pkgs/os-specific/linux/guvcview/default.nix
> @@ -1,5 +1,5 @@
>  { config, stdenv, fetchurl, intltool, pkgconfig
> -, gtk3, portaudio, SDL2, ffmpeg, udev, libusb1, libv4l, alsaLib, gsl
> +, gtk3-x11, portaudio, SDL2, ffmpeg, udev, libusb1, libv4l, alsaLib, gsl, wrapGAppsHook

You were right. `gtk3` and `gtk3-x11` seems to be the same for me as `nix-build -A` had to do nothing with this change.
