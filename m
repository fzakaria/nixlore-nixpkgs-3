From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: Pass appropriate cmake flags into internal llama-cpp
Date: Sat, 02 Jan 2027 13:19:14 +0000
Message-ID: <606755.rc5122543153@nixpkgs.nixlore.dev>
In-Reply-To: <606755.rc5122530527@nixpkgs.nixlore.dev>
References: <606755@nixpkgs.nixlore.dev> <606755.rc5122530527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606755#discussion_r5122543153
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -274,11 +288,43 @@ goBuild (finalAttrs: {
> [...]
> +            (lib.cmakeBool "LLAMA_BUILD_IS_DEV" false)
> +            (lib.cmakeBool "LLAMA_OPENSSL" true)
> +            (lib.cmakeBool "LLAMA_TESTS_INSTALL" false)
> +            (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_LLAMA_CPP" "$TMPDIR/llama-cpp-src")
> +            (lib.cmakeFeature "LLAMA_BUILD_NUMBER" (
> +              lib.strings.removePrefix "b" finalAttrs.passthru.llamaCppVersion
> +            ))
> +            (lib.cmakeFeature "OLLAMA_MLX_BACKENDS" "")

I guess so, because we use the prebuilt MLX libraries and https://github.com/NixOS/nixpkgs/pull/607944 also keeps that empty, right?

Can you please confirm, @ETCaton?
