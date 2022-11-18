From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Fri, 18 Nov 2022 14:36:57 +0000
Message-ID: <82131.rc1026512930@nixpkgs.nixlore.dev>
In-Reply-To: <82131.rc1026361648@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.rc1026361648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r1026512930
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
> @@ -156,7 +156,7 @@ let
>          echo "-B${targetLlvmLibraries.compiler-rt}/lib" >> $out/nix-support/cc-cflags
>        '' + lib.optionalString (!stdenv.targetPlatform.isWasm) ''
>          echo "--unwindlib=libunwind" >> $out/nix-support/cc-cflags
> -      '' + lib.optionalString (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.useLLVM or false) ''
> +      '' + lib.optionalString (!stdenv.targetPlatform.isWasm && !stdenv.targetPlatform.isFreeBSD && stdenv.targetPlatform.useLLVM or false) ''

Well forcing `-lunwind` is a sledgehammer I am skeptical enough, and it was causing failures even if its absense was also causing failures. I think it would be good to figure out why this was needed in the first place.
