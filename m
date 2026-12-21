From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix vulkan build with prefetch shaderc deps
Date: Mon, 21 Dec 2026 13:00:40 +0000
Message-ID: <605331.rc5001467754@nixpkgs.nixlore.dev>
In-Reply-To: <605331.patch.daf070e753b1@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev> <605331.patch.daf070e753b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331#discussion_r5001467754
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221130040.85_-U8A0Zc8ypNXwsuoiGbAm-Sy7DgjoFsoILimC3Xg@z>

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -225,6 +255,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      (cmakeFeature "CMAKE_C_FLAGS" "-D__ARM_FEATURE_DOTPROD=1")
>      (cmakeBool "LLAMA_METAL_EMBED_LIBRARY" true)
>    ]
> +  ++ optionals vulkanSupport [
> +    (cmakeFeature "GGML_VULKAN_SHADERC_SOURCE_DIR" "${shadercDeps}")

```suggestion
    (cmakeFeature "GGML_VULKAN_SHADERC_SOURCE_DIR" shadercDeps.outPath)
```
nit
