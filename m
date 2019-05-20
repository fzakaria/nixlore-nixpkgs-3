From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Mon, 20 May 2019 20:50:13 +0000
Message-ID: <60985.rc285762966@nixpkgs.nixlore.dev>
In-Reply-To: <60985.rc285758729@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev> <60985.rc285758729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#discussion_r285762966
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -80,6 +81,16 @@ stdenv.mkDerivation rec {
>          --prefix PYTHONPATH : ${pythonPackages.numpy}/${python.sitePackages}
>      '';
>  
> +  # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib can be

Is it really a good idea to add that RPATH entry to all binaries (once you include the hook)? I remember being bothered by some other hooks, like rpath stripping, not being configurable in that respect.
