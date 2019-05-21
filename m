From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Tue, 21 May 2019 10:51:48 +0000
Message-ID: <60985.rc285964924@nixpkgs.nixlore.dev>
In-Reply-To: <60985.patch.28a09189166c@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev> <60985.patch.28a09189166c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#discussion_r285964924
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -80,6 +81,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib can be
> +  # found. See the explanation in libglvnd.
> +  postFixup = optionalString cudaSupport ''
> +    for program in $out/bin/blender $out/bin/.blender-wrapped; do
> +      isELF "$program" || continue
> +      origRpath=$(patchelf --print-rpath "$program")
> +      patchelf --set-rpath "$origRpath:${libGL_driver.driverLink}/lib" "$program"

Maybe we want to put `driverLink` path first instead? This way if a package depends on Mesa or nvidia drivers directly it would still load system-wide drivers, not the ones it was linked with -- that's the behavior we arguably expect. It's especially important with nvidia because its driver libraries require exactly the same kernel module version and provide stable ABI.
