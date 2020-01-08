From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.4.0 -> unstable-2020-01-05
Date: Wed, 08 Jan 2020 02:32:06 +0000
Message-ID: <75413.rc364041423@nixpkgs.nixlore.dev>
In-Reply-To: <75413.rc357461055@nixpkgs.nixlore.dev>
References: <75413@nixpkgs.nixlore.dev> <75413.rc357461055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75413#discussion_r364041423
X-GitHub-Login: aanderse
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

@jtojnar good point. I did some more research and it looks like `gtk3` support is still experimental. All distros I checked were sticking with `gtk2`, as recommended by upstream. I had troubles getting `pcsx2` to even build with `gtk3`. I think it would take more time than I am willing to put into this for me to figure out how to get the package to compile with `gtk3`. Sorry :disappointed:
