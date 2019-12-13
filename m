From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.4.0 -> unstable-2020-01-05
Date: Fri, 13 Dec 2019 02:25:51 +0000
Message-ID: <75413.rc357461055@nixpkgs.nixlore.dev>
In-Reply-To: <75413.patch.d30de7887a03@nixpkgs.nixlore.dev>
References: <75413@nixpkgs.nixlore.dev> <75413.patch.d30de7887a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75413#discussion_r357461055
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/pcsx2/default.nix b/pkgs/misc/emulators/pcsx2/default.nix
> @@ -1,57 +1,80 @@
> [...]
> -, wxGTK30, zlib }:
> +
> +
> +{ alsaLib, cmake, fetchFromGitHub, glib, gettext, harfbuzz, lib, libaio
> +, libpng, libpcap, libxml2, makeWrapper, perl, pkgconfig, portaudio
> +, SDL2, soundtouch, stdenv, udev, wxGTK, zlib
> +
> +, gtk2Support ? true, gtk2

Why keep the gtk2 support? Either way, GTK 3 and GTK 2 support is mutually exclusive in both WxWidgets and [pcsx2](https://github.com/PCSX2/pcsx2/blob/9c65b73ae6ae383de6c727f4ee900446f2430646/cmake/SearchForStuff.cmake#L40-L44) so you might want to have just a single argument for choosing.
