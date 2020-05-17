From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: 25.0.3 -> 25.0.8, use addOpenGLRunpath
Date: Sun, 17 May 2020 21:07:24 +0000
Message-ID: <86214.rc426305090@nixpkgs.nixlore.dev>
In-Reply-To: <86214.rc425215692@nixpkgs.nixlore.dev>
References: <86214@nixpkgs.nixlore.dev> <86214.rc425215692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86214#discussion_r426305090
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

I'm not sure if the other line is still necessary as well, but it's probably fine.
