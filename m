From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libextractor: add support for gstreamer plugin
Date: Tue, 28 Apr 2020 16:14:53 +0000
Message-ID: <65835.rc416744025@nixpkgs.nixlore.dev>
In-Reply-To: <65835.rc407056223@nixpkgs.nixlore.dev>
References: <65835@nixpkgs.nixlore.dev> <65835.rc407056223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65835#discussion_r416744025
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

Ok, I'll leave it `true` and add a comment.
