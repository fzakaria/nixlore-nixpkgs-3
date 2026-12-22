From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix vulkan build with prefetch shaderc deps
Date: Tue, 22 Dec 2026 18:38:46 +0000
Message-ID: <605331.rc5022126951@nixpkgs.nixlore.dev>
In-Reply-To: <605331.patch.8ca15565be41@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev> <605331.patch.8ca15565be41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331#discussion_r5022126951
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222183846.GXKp3sxeYaVwx_OAu39KbTL9bGaw08pOCHHMROl1UVQ@z>

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -132,10 +166,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>    ++ optionals cudaSupport [
>      cudaPackages.cuda_nvcc
>      autoAddDriverRunpath
> -  ]
> -  # `glslc` is used at build time to compile the shaders
> -  ++ optionals vulkanSupport [

Building shaderc requires python, which is not available unless doCheck = true, which is false for cross-builds. (`pkgsCross.aarch64-multiplatform.llama-cpp-vulkan`)
