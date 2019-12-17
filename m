From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Tue, 17 Dec 2019 05:34:55 +0000
Message-ID: <75798.rc358603781@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.cdbf3f78bfd1@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.cdbf3f78bfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r358603781
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -67,25 +68,29 @@ in stdenv.mkDerivation rec {
> [...]
>      "-DARROW_PLASMA=ON"
> -    "-DARROW_PYTHON=ON"
> +    "-DARROW_PYTHON=${if static then "OFF" else "ON"}"
>      "-Duriparser_SOURCE=SYSTEM"
> -  ] ++ stdenv.lib.optional (!stdenv.isx86_64) "-DARROW_USE_SIMD=OFF";
> +    "-DARROW_BUILD_STATIC:BOOL=${if static then "ON" else "OFF"}"
> +    "-DARROW_BUILD_SHARED:BOOL=${if static then "OFF" else "ON"}"
> +    "-DOPENSSL_USE_STATIC_LIBS=${if static then "ON" else "OFF"}"

Also let’s not set for shared.
