From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vivaldi: add support for proprietary codecs
Date: Sun, 25 Jun 2017 16:10:22 +0000
Message-ID: <26842.rc123902493@nixpkgs.nixlore.dev>
In-Reply-To: <26842.patch.38e4c28abf29@nixpkgs.nixlore.dev>
References: <26842@nixpkgs.nixlore.dev> <26842.patch.38e4c28abf29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26842#discussion_r123902493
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

Wouldn't that introduce a circular dependency between `vivaldi` and `vivaldi-ffmpeg-codecs`?

In any case, this doesn't seem to work. I don't think it's possible to find the Chromium version without starting the browser and looking at vivaldi://about/ or checking the changelog.
