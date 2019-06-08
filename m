From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Sat, 08 Jun 2019 18:44:06 +0000
Message-ID: <60985.rc291815925@nixpkgs.nixlore.dev>
In-Reply-To: <60985.rc290238476@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev> <60985.rc290238476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#discussion_r291815925
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -17,17 +17,23 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    outputs = [ "out" "dev" ];
>  
> +  # Set RUNPATH so that driver libraries in /run/opengl-driver(-32)/lib can be found.
> +  # See the explanation in addOpenGLRunpath.
> +  postFixup = ''
> +    addOpenGLRunpath $out/lib/libvulkan.so

Opened #62870 to set absolute paths in NVidia ICD files.
Also related:
- #62859: Fix that will enable actually dropping RUNPATH in dispatch libraries and LD_LIBRARY_PATH in `opengl.nix`.
- #62869: Will enable also dropping `XDG_DATA_DIRS` in `opengl.nix`.
