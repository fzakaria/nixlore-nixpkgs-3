From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm: factor out compiler-rt, fix libstdcxxStdenv sanitizer headers
Date: Wed, 23 May 2018 00:14:07 +0000
Message-ID: <39743.rc190091328@nixpkgs.nixlore.dev>
In-Reply-To: <39743.rc190070058@nixpkgs.nixlore.dev>
References: <39743@nixpkgs.nixlore.dev> <39743.rc190070058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39743#discussion_r190091328
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/6/clang/default.nix b/pkgs/development/compilers/llvm/6/clang/default.nix
> @@ -51,13 +53,17 @@ let
>      outputs = [ "out" "lib" "python" ];
>  
>      # Clang expects to find LLVMgold in its own prefix
> -    # Clang expects to find sanitizer libraries in its own prefix
> +    # Clang expects to find sanitizer libraries and headers in its own prefix
>      postInstall = ''

Sounds good! If it's a big deal, we can look into it later--don't mean to push all of our LLVM-related TODO's onto your PR! :grin:

But if you don't mind taking a look that'd be great! Thanks!
