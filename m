From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] llvm 3.9: Download and build Polly
Date: Tue, 06 Dec 2016 17:35:43 +0000
Message-ID: <20941.rc91129972@nixpkgs.nixlore.dev>
In-Reply-To: <20941.patch.5cb65af1aad4@nixpkgs.nixlore.dev>
References: <20941@nixpkgs.nixlore.dev> <20941.patch.5cb65af1aad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20941#discussion_r91129972
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/3.9/clang/default.nix b/pkgs/development/compilers/llvm/3.9/clang/default.nix
> @@ -17,7 +17,10 @@ let
>  
>      cmakeFlags = [
>        "-DCMAKE_CXX_FLAGS=-std=c++11"
> +      "-DWITH_POLLY:Bool=true"
> +      "-DLINK_POLLY_INTO_TOOLS:Bool=true"            "-DLLVM_LINK_LLVM_DYLIB:Bool=true"
>      ] ++
> +#    (stdenv.lib.optional llvm.enableSharedLibraries "-DLLVM_LINK_LLVM_DYLIB:Bool=true") ++

how can i do this? That is, how to reference the input argument to a build dependency?
