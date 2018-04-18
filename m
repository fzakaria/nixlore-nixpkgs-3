From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: refactor (fx, clenup, description, cosmetics, add maintainer)
Date: Wed, 18 Apr 2018 17:49:44 +0000
Message-ID: <39117.rc182514031@nixpkgs.nixlore.dev>
In-Reply-To: <39117.patch.9b4b21c6abba@nixpkgs.nixlore.dev>
References: <39117@nixpkgs.nixlore.dev> <39117.patch.9b4b21c6abba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39117#discussion_r182514031
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -37,15 +37,13 @@ stdenv.mkDerivation rec {
> [...]
> +  ] ++ lib.optionals useGtk [ intltool wrapGAppsHook ];
>  
>    buildInputs = [
>      fribidi fontconfig freetype jansson zlib
>      libass libiconv libsamplerate libxml2 bzip2
>      libogg libopus libtheora libvorbis libdvdcss a52dec libmkv
> -    lame ffmpeg libdvdread libdvdnav libbluray mp4v2 mpeg2dec x264 x265 libvpx
> +    lame libdvdread libdvdnav libbluray mp4v2 mpeg2dec x264 x265 libvpx

I missed to contribute rm of this in the previous commit, that made switch from `ffmpeg` to `libav_12`.
