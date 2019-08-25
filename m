From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightspark: init at 0.8.1
Date: Sun, 25 Aug 2019 12:38:04 +0000
Message-ID: <67425.rc317396378@nixpkgs.nixlore.dev>
In-Reply-To: <67425.patch.383618d6e2ae@nixpkgs.nixlore.dev>
References: <67425@nixpkgs.nixlore.dev> <67425.patch.383618d6e2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67425#discussion_r317396378
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lightspark/default.nix b/pkgs/misc/lightspark/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, cmake, curl, zlib, ffmpeg, glew, pcre
> +, rtmpdump, cairo, boost, SDL2, SDL2_mixer, libjpeg, gnome2, lzma, nasm
> +, llvm_39, glibmm
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "lightspark-${version}";

Please use ``pname``.
