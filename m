From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Tue, 04 Jun 2019 10:53:11 +0000
Message-ID: <60985.rc290238476@nixpkgs.nixlore.dev>
In-Reply-To: <60985.patch.1860e506e7f2@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev> <60985.patch.1860e506e7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#discussion_r290238476
X-GitHub-Login: arianvp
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

This _should not_ be needed.

Vulkan Loader doesn't need the `openGLRunpath` hardcoded because it will look  up libraries not in the opengl path but in whatever   the ICD json points to.  So vulkan will never look in `/run/opengl-driver/lib`,
it will instead look in `/nix/store/y99l7729c0157a52y9qfzi3zg4f94b57-mesa-noglu-18.3.4-drivers/lib/libvulkan_intel.so`     because the `ICD` in `/run/opengl-driver/share/vulkan/icd.d` says so

```
cat /run/opengl-driver/share/vulkan/icd.d/intel_icd.x86_64.json 
{
    "ICD": {
        "api_version": "1.1.90",
        "library_path": "/nix/store/y99l7729c0157a52y9qfzi3zg4f94b57-mesa-noglu-18.3.4-drivers/lib/libvulkan_intel.so"
    },
    "file_format_version": "1.0.0"
}

```
