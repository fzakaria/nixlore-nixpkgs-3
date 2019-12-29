From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Sun, 29 Dec 2019 23:15:57 +0000
Message-ID: <75798.rc361878241@nixpkgs.nixlore.dev>
In-Reply-To: <75798.rc361877861@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.rc361877861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r361878241
X-GitHub-Login: tobim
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

I removed all the `make` related stuff from the expression because it won't have any effect since `cmake` does the build now. CMake supports windows much better than Make, so I'd be surprised if similar extra work will be required. But it should be tested of course.
