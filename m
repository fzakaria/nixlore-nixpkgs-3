From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] guvcview: fix gsettings filechooser errors
Date: Mon, 06 Apr 2020 08:53:15 +0000
Message-ID: <84449.rc403929208@nixpkgs.nixlore.dev>
In-Reply-To: <84449.rc403892632@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev> <84449.rc403892632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449#discussion_r403929208
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/guvcview/default.nix b/pkgs/os-specific/linux/guvcview/default.nix
> @@ -1,5 +1,5 @@
>  { config, stdenv, fetchurl, intltool, pkgconfig
> -, gtk3, portaudio, SDL2, ffmpeg, udev, libusb1, libv4l, alsaLib, gsl
> +, gtk3-x11, portaudio, SDL2, ffmpeg, udev, libusb1, libv4l, alsaLib, gsl, wrapGAppsHook

If you build `gtk3` you will quickly find this schema (and gtk3 wouldn't function properly without it)
```suggestion
, gtk3, portaudio, SDL2, ffmpeg, udev, libusb1, libv4l, alsaLib, gsl, wrapGAppsHook
```
