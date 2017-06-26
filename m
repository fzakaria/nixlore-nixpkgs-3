From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vivaldi: add support for proprietary codecs
Date: Mon, 26 Jun 2017 22:57:06 +0000
Message-ID: <26842.rc124142329@nixpkgs.nixlore.dev>
In-Reply-To: <26842.patch.38e4c28abf29@nixpkgs.nixlore.dev>
References: <26842@nixpkgs.nixlore.dev> <26842.patch.38e4c28abf29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26842#discussion_r124142329
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix b/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
> @@ -0,0 +1,51 @@
> [...]
> +, dbus_glib, gtk2, gtk3, libexif, libpulseaudio, libXScrnSaver, ninja, nss
> +, pciutils, pkgconfig, python2, xdg_utils
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "${product}-${version}";
> +  product = "vivaldi-ffmpeg-codecs";
> +  version = "59.0.3071.104";

It's not possible for the packages to go out of sync now, the vivaldi build will fail if vivaldi-ffmpeg-codecs isn't built from the same Chromium version.

A single project for both would probably mean rebuilding ffmpeg even when Vivaldi didn't update its Chromium version. As the Chromium source is pretty large (~3.5 GB) and compiles rather slowly, I'd like to avoid that.
