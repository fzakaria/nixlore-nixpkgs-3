From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Mon, 20 May 2019 20:37:37 +0000
Message-ID: <60985.rc285758729@nixpkgs.nixlore.dev>
In-Reply-To: <60985.patch.28a09189166c@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev> <60985.patch.28a09189166c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#discussion_r285758729
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -80,6 +81,16 @@ stdenv.mkDerivation rec {
>          --prefix PYTHONPATH : ${pythonPackages.numpy}/${python.sitePackages}
>      '';
>  
> +  # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib can be

Maybe this can be abstracted into a hook? The code is very similar. I think we could do with `patchelf`ing all stuff in `/bin` and `/lib` in it.
