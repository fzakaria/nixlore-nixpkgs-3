From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm: factor out compiler-rt, fix libstdcxxStdenv sanitizer headers
Date: Tue, 22 May 2018 22:00:02 +0000
Message-ID: <39743.rc190066864@nixpkgs.nixlore.dev>
In-Reply-To: <39743.rc189403013@nixpkgs.nixlore.dev>
References: <39743@nixpkgs.nixlore.dev> <39743.rc189403013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39743#discussion_r190066864
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/6/clang/default.nix b/pkgs/development/compilers/llvm/6/clang/default.nix
> @@ -51,13 +51,17 @@ let
> [...]
> -    # Clang expects to find sanitizer libraries in its own prefix
> +    # Clang expects to find sanitizer libraries and headers in its own prefix
>      postInstall = ''
>        if [ -e ${llvm}/lib/LLVMgold.so ]; then
>          ln -sv ${llvm}/lib/LLVMgold.so $out/lib
>        fi
>  
> -      ln -sv ${llvm}/lib/clang/${release_version}/lib $out/lib/clang/${release_version}/

Eh, I'll just not worry about it for now.
