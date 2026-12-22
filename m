From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix vulkan build with prefetch shaderc deps
Date: Tue, 22 Dec 2026 21:25:01 +0000
Message-ID: <605331.rc5024123169@nixpkgs.nixlore.dev>
In-Reply-To: <605331.rc5001288035@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev> <605331.rc5001288035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331#discussion_r5024123169
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222212501.ogxBBl2oR7QYAQyMz3BAOjoP4n0_a5CaOrAMeN8t6Wo@z>

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -60,6 +60,40 @@ let
>    buildNumber = "13368";
>    buildCommit = "7b923e6";
>  
> +  # Refs pinned in upstream ggml/src/ggml-vulkan/cmake/shaderc/sources.json

My experience has been that these dependencies are not high breakage risks, and devendoring is generally safe. At worst, a package might need a newer version than has been widely adopted, but nixpkgs should be at lower than average risk of that. Devendoring isn't always especially *important*, but glslang is slow to compile and getting correctness updates sooner is nice.

I would not recommend supporting both cases simultaneously.
