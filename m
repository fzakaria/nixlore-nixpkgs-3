From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Tue, 26 Feb 2019 15:26:07 +0000
Message-ID: <55750.rc260337995@nixpkgs.nixlore.dev>
In-Reply-To: <55750.patch.b86e62d30d46@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev> <55750.patch.b86e62d30d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#discussion_r260337995
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/default.nix b/pkgs/development/compilers/llvm/7/default.nix
> @@ -77,13 +77,63 @@ let
> [...]
>  
>    libraries = stdenv.lib.makeExtensible (libraries: let
>      callPackage = newScope (libraries // buildLlvmTools // { inherit stdenv cmake libxml2 python isl release_version version fetch; });
>    in {
>  
> -    compiler-rt = callPackage ./compiler-rt.nix {};
> +    compiler-rt = callPackage ./compiler-rt.nix {
> +      stdenv = if stdenv.hostPlatform.useLLVM or false

Oh can do you do the `stdenv.hostPlatform.cc = "llvm"` thing?
