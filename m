From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Tue, 04 Jun 2019 18:28:45 +0000
Message-ID: <60985.rc290434807@nixpkgs.nixlore.dev>
In-Reply-To: <60985.rc290238476@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev> <60985.rc290238476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#discussion_r290434807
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

It is currently needed for NVidia because the library_path is only a name:
```
$ cat /run/opengl-driver-32/share/vulkan/icd.d/nvidia.json 
{
    "file_format_version" : "1.0.0",
    "ICD": {
        "library_path": "libGLX_nvidia.so",
        "api_version" : "1.1.99"
    }
}
```
I think we should patch it and then remove the runpath.
