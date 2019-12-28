From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sat, 28 Dec 2019 20:45:31 +0000
Message-ID: <75798.rc361812979@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.c06a0b2c8cf5@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.c06a0b2c8cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361812979
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -14,56 +15,50 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
> -
> -  makeFlags = [
> -    "ZSTD_LEGACY_SUPPORT=${if legacySupport then "1" else "0"}"
> -  ] ++ stdenv.lib.optional stdenv.hostPlatform.isWindows "OS=Windows";
> +  cmakeFlags = [
> +    "-DZSTD_BUILD_SHARED:BOOL=${if static then "OFF" else "ON"}"

This one is `enableShared`
https://github.com/facebook/zstd/blob/6f4341c43259031771d74fd06f7080aa85ac2ce2/build/cmake/lib/CMakeLists.txt#L13-L14
