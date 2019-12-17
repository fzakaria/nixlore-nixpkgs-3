From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Tue, 17 Dec 2019 20:12:23 +0000
Message-ID: <75798.rc359004899@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.c06a0b2c8cf5@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.c06a0b2c8cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r359004899
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -14,56 +15,50 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DZSTD_BUILD_SHARED:BOOL=${if static then "OFF" else "ON"}"
> +    "-DZSTD_LEGACY_SUPPORT:BOOl=${if legacySupport then "ON" else "OFF"}"
> +    "-DZSTD_BUILD_TESTS:BOOL=ON"
> +  ];
> +  cmakeDir = "../build/cmake";
> +  dontUseCmakeBuildDir = true;
> +  preConfigure = ''
> +    mkdir -p build_ && cd $_

ugh, don't like this but i guess it's necessary.
