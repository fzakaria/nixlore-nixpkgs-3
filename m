From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: setup addOpenGLRunpath
Date: Thu, 14 May 2020 06:42:40 +0000
Message-ID: <87588.rc424903868@nixpkgs.nixlore.dev>
In-Reply-To: <87588.rc422943188@nixpkgs.nixlore.dev>
References: <87588@nixpkgs.nixlore.dev> <87588.rc422943188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87588#discussion_r424903868
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg-full/default.nix b/pkgs/development/libraries/ffmpeg-full/default.nix
> @@ -444,6 +444,12 @@ stdenv.mkDerivation rec {
>      cp -a tools/qt-faststart $out/bin/
>    '';
>  
> +  postFixup = optionalString stdenv.isLinux ''
> +    # Set RUNPATH so that libnvcuvid in /run/opengl-driver(-32)/lib can be found.
> +    # See the explanation in addOpenGLRunpath.
> +    addOpenGLRunpath $out/lib/libavcodec.so*

Thanks for checking that. The original fixup only considered libnvcuvid (only in libavcodec.so*). I've updated the PR to also handle the libcuda references (libavcodec & libavutil) for ffmpeg and ffmpeg-full. I've checked the other library files and found no further references to libnvcuvid or libcuda for ffmpeg and ffmpeg-full.
