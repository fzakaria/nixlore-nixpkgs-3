From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dolphin-emu fixes and updates
Date: Thu, 22 Aug 2019 07:16:29 +0000
Message-ID: <67235.rc316528044@nixpkgs.nixlore.dev>
In-Reply-To: <67235.patch.9e8a56d335db@nixpkgs.nixlore.dev>
References: <67235@nixpkgs.nixlore.dev> <67235.patch.9e8a56d335db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67235#discussion_r316528044
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/default.nix b/pkgs/misc/emulators/dolphin-emu/default.nix
> @@ -1,10 +1,10 @@
> [...]
> +{ mkDerivation, lib, pkgconfig, cmake, bluez, ffmpeg, libao, gtk2, glib, libGLU_combined
>  , gettext, libpthreadstubs, libXrandr, libXext, readline, openal
>  , libXdmcp, portaudio, fetchFromGitHub, libusb, libevdev
>  , wxGTK30, soundtouch, miniupnpc, mbedtls, curl, lzo, sfml
>  , libpulseaudio ? null }:
>  
> -stdenv.mkDerivation rec {
> +mkDerivation rec {

I don't see anything qt related in the `buildInputs`?
