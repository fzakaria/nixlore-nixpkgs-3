From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: setup addOpenGLRunpath
Date: Mon, 11 May 2020 10:29:56 +0000
Message-ID: <87588.rc422943188@nixpkgs.nixlore.dev>
In-Reply-To: <87588.patch.96638775aa8f@nixpkgs.nixlore.dev>
References: <87588@nixpkgs.nixlore.dev> <87588.patch.96638775aa8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87588#discussion_r422943188
X-GitHub-Login: flokli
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

do you also need to add `libavutil.so*` and `libavfilter.so*`?

At least for libavutil, I also found a `libcuda.so.1^@Cannot load %s` in the binary stream…

This obviously is also broken for `ffmpeg` already.
