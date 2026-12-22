From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix vulkan build with prefetch shaderc deps
Date: Tue, 22 Dec 2026 02:08:53 +0000
Message-ID: <605331.rc5010690854@nixpkgs.nixlore.dev>
In-Reply-To: <605331.rc5001288035@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev> <605331.rc5001288035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331#discussion_r5010690854
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222020853.48Ajwi1qG5ZiFqleaXa2U9sPJUuUboktuhPR3al2whc@z>

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -60,6 +60,40 @@ let
>    buildNumber = "13368";
>    buildCommit = "7b923e6";
>  
> +  # Refs pinned in upstream ggml/src/ggml-vulkan/cmake/shaderc/sources.json

It works, but doesn't seem to be what upstream intends. Details below.
