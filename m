From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] guvcview: fix gsettings filechooser errors
Date: Mon, 06 Apr 2020 08:32:26 +0000
Message-ID: <84449.rc403916372@nixpkgs.nixlore.dev>
In-Reply-To: <84449.rc403892632@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev> <84449.rc403892632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449#discussion_r403916372
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/guvcview/default.nix b/pkgs/os-specific/linux/guvcview/default.nix
> @@ -1,5 +1,5 @@
>  { config, stdenv, fetchurl, intltool, pkgconfig
> -, gtk3, portaudio, SDL2, ffmpeg, udev, libusb1, libv4l, alsaLib, gsl
> +, gtk3-x11, portaudio, SDL2, ffmpeg, udev, libusb1, libv4l, alsaLib, gsl, wrapGAppsHook

According to `nix-locate`, this is the only package that has the file `org.gtk.Settings.FileChooser.gschema.xml`, as opposed to `gtk3`.
