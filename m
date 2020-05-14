From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: 25.0.3 -> 25.0.8, use addOpenGLRunpath
Date: Thu, 14 May 2020 15:14:02 +0000
Message-ID: <86214.rc425215692@nixpkgs.nixlore.dev>
In-Reply-To: <86214.patch.a311224450cd@nixpkgs.nixlore.dev>
References: <86214@nixpkgs.nixlore.dev> <86214.patch.a311224450cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86214#discussion_r425215692
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -80,6 +81,10 @@ in mkDerivation rec {
>          --prefix "LD_LIBRARY_PATH" : "${xorg.libX11.out}/lib:${vlc}/lib"
>    '';
>  
> +  postFixup = stdenv.lib.optionalString stdenv.isLinux ''
> +      addOpenGLRunpath $out/lib/lib*.so

This probably needs a bit more investigation:
```
❯ ag -a dlopen result/lib
Binary file libobsglad.so matches.
Binary file libobsglad.so.0 matches.
Binary file libobs.so matches.
Binary file libobs.so.0 matches.
Binary file obs-plugins/linux-decklink.so matches.
Binary file obs-plugins/obs-ffmpeg.so matches.
Binary file obs-plugins/vlc-video.so matches.
```
Did you check `obs-ffmpeg.so` only `dlopen`s `libavcodec.so`, which should be fixed by https://github.com/NixOS/nixpkgs/pull/87588?
