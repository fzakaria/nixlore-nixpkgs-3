From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: 25.0.3 -> 25.0.8, use addOpenGLRunpath
Date: Sat, 16 May 2020 18:19:35 +0000
Message-ID: <86214.rc426177932@nixpkgs.nixlore.dev>
In-Reply-To: <86214.rc425215692@nixpkgs.nixlore.dev>
References: <86214@nixpkgs.nixlore.dev> <86214.rc425215692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86214#discussion_r426177932
X-GitHub-Login: elohmeier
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

I've just tested against the fixed ffmpeg from #87968 without the addOpenGLRunpath change in obs.
The ffmpeg change is not fixing it for obs, I get the following log output when starting obs:
`error: os_dlopen(libnvidia-encode.so.1->libnvidia-encode.so.1): libnvidia-encode.so.1: cannot open shared object file: No such file or directory`.
