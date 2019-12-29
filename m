From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sun, 29 Dec 2019 23:08:05 +0000
Message-ID: <75798.rc361877861@nixpkgs.nixlore.dev>
In-Reply-To: <75798.patch.c06a0b2c8cf5@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.patch.c06a0b2c8cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361877861
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -14,56 +15,46 @@ stdenv.mkDerivation rec {
> [...]
>      # work find, and I'm not sure how to write the condition.
>      ++ stdenv.lib.optional stdenv.hostPlatform.isWindows ./mcfgthreads-no-pthread.patch;
>  
> -  nativeBuildInputs = stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
> -
> -  makeFlags = [
> -    "ZSTD_LEGACY_SUPPORT=${if legacySupport then "1" else "0"}"
> -  ] ++ stdenv.lib.optional stdenv.hostPlatform.isWindows "OS=Windows";

I'm not sure if we are breaking windows support here. This was added just recently in ca764362981931a128c9ec5cb37c8327f134dbbf cc @Ericson2314
