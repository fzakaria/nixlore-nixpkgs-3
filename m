From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Mon, 19 Mar 2018 21:31:59 +0000
Message-ID: <37369.rc175593079@nixpkgs.nixlore.dev>
In-Reply-To: <37369.patch.ad1d918dc709@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev> <37369.patch.ad1d918dc709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#discussion_r175593079
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -640,9 +640,7 @@ in
>  
>          environment =
>            {
> -            XORG_DRI_DRIVER_PATH = "/run/opengl-driver/lib/dri"; # !!! Depends on the driver selected at runtime.
> -            LD_LIBRARY_PATH = concatStringsSep ":" (
> -              [ "${xorg.libX11.out}/lib" "${xorg.libXext.out}/lib" "/run/opengl-driver/lib" ]
> +            LD_LIBRARY_PATH = concatStringsSep ":" ([ "/run/opengl-driver/lib" ]

~~Redundant code here.~~ Never mind, just looked confusing in the GitHub view.
