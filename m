From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Mon, 16 Dec 2019 23:01:52 +0000
Message-ID: <75798.rc358512072@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.cdbf3f78bfd1@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.cdbf3f78bfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r358512072
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -67,25 +68,29 @@ in stdenv.mkDerivation rec {
> [...]
> -    "-DARROW_BUILD_TESTS=ON"
> +    "-DARROW_BUILD_TESTS=${if static then "OFF" else "ON"}"
>      "-DARROW_DEPENDENCY_SOURCE=SYSTEM"
> +    "-DARROW_JEMALLOC=${if static then "OFF" else "ON"}"
>      "-DARROW_PARQUET=ON"
>      "-DARROW_PLASMA=ON"
> -    "-DARROW_PYTHON=ON"
> +    "-DARROW_PYTHON=${if static then "OFF" else "ON"}"

For each case where you disable a feature on `static`, please add a comment on why the feature is disabled (e.g. because upstream doesn't support that feature in combination with static builds, or because the dependencies aren't packaged accordingly in nixpkgs, etc.).

This is so that this knowledge you gained on the way to this is not lost to the next person who may want to work on enabling that feature in conjunction with static builds.
