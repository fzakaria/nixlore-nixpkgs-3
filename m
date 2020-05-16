From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: 25.0.3 -> 25.0.8, use addOpenGLRunpath
Date: Sat, 16 May 2020 20:02:09 +0000
Message-ID: <86214.rc426186145@nixpkgs.nixlore.dev>
In-Reply-To: <86214.rc425215692@nixpkgs.nixlore.dev>
References: <86214@nixpkgs.nixlore.dev> <86214.rc425215692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86214#discussion_r426186145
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

So something inside `obs` tries to `dlopen` `libnvidia-encode.so.1` directly, okay.

I did a `ag -a libnv result/`:
```
Binary file lib/obs-plugins/obs-ffmpeg.so matches.
```

it looks like `lib/obs-plugins/obs-ffmpeg.so` is what's trying to open this - so we should need to patch this, which isn't covered by your glob `$out/lib/lib*.so`? :confused:
