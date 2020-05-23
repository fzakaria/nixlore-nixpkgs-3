From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add options for QuickSync and libaom AV1
Date: Sat, 23 May 2020 00:17:28 +0000
Message-ID: <72941.rc429495248@nixpkgs.nixlore.dev>
In-Reply-To: <72941.patch.d8edb60f9fa4@nixpkgs.nixlore.dev>
References: <72941@nixpkgs.nixlore.dev> <72941.patch.d8edb60f9fa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72941#discussion_r429495248
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -163,6 +169,8 @@ stdenv.mkDerivation rec {
>      bzip2 fontconfig freetype gnutls libiconv lame libass libogg libssh libtheora
>      libvdpau libvorbis lzma soxr x264 x265 xvidcore zlib libopus speex nv-codec-headers
>    ] ++ optional openglSupport libGLU_combined
> +    ++ optional libmfxSupport intel-media-sdk
> +    ++ optional vpxSupport libaom

Did you mean to use `libaomSupport` here?
