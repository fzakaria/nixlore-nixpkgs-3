From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] FreeBSD packages: Init at 13.1
Date: Fri, 18 Nov 2022 13:42:33 +0000
Message-ID: <82131.rc1026450508@nixpkgs.nixlore.dev>
In-Reply-To: <82131.rc1026361648@nixpkgs.nixlore.dev>
References: <82131@nixpkgs.nixlore.dev> <82131.rc1026361648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82131#discussion_r1026450508
X-GitHub-Login: sternenseemann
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

Yeah, this seems wrong as we are doing ` useLLVM`
