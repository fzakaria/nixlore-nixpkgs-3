From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix vulkan build with prefetch shaderc deps
Date: Mon, 21 Dec 2026 12:46:00 +0000
Message-ID: <605331.rc5001288035@nixpkgs.nixlore.dev>
In-Reply-To: <605331.patch.daf070e753b1@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev> <605331.patch.daf070e753b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331#discussion_r5001288035
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221124600.WgEX5PkIouUhI32r9_AygDWstrZnf2XuWl-nFAloFts@z>

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -60,6 +60,40 @@ let
>    buildNumber = "13368";
>    buildCommit = "7b923e6";
>  
> +  # Refs pinned in upstream ggml/src/ggml-vulkan/cmake/shaderc/sources.json

Should we use versions from nixpkgs instead? Like:

```
shadercDeps = runCommand "ggml-vulkan-shaderc-sources" { } ''
  cp -r --no-preserve=mode ${shaderc.src} $out
  ln -s ${glslang.src} $out/third_party/glslang
  ln -s ${spirv-tools.src} $out/third_party/spirv-tools
  ln -s ${spirv-headers.src} $out/third_party/spirv-headers
'';
```
