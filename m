From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: add support for gstreamer plugin
Date: Sat, 11 Apr 2020 17:39:57 +0000
Message-ID: <65835.rc407090228@nixpkgs.nixlore.dev>
In-Reply-To: <65835.rc407056223@nixpkgs.nixlore.dev>
References: <65835@nixpkgs.nixlore.dev> <65835.rc407056223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65835#discussion_r407090228
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libextractor/default.nix b/pkgs/development/libraries/libextractor/default.nix
> @@ -1,8 +1,19 @@
> -{ fetchurl, stdenv, libtool, gettext, zlib, bzip2, flac, libvorbis
> +{ fetchurl, stdenv, substituteAll
> +, libtool, gettext, zlib, bzip2, flac, libvorbis
>  , exiv2, libgsf, rpm, pkgconfig, fetchpatch
> +, gstreamerSupport ? true, gst_all_1 ? null

Libextractor includes a cli tool `extract` which I am using e.g. for generating git-annex metadata. I would consider this an end user package. Would you, @doronbehar?
Without gstreamer, there is e.g. no support for id3 tags in mp3 files and worse flac tag support.
