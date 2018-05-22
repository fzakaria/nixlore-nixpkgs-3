From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm: factor out compiler-rt, fix libstdcxxStdenv sanitizer headers
Date: Tue, 22 May 2018 23:59:26 +0000
Message-ID: <39743.rc190089062@nixpkgs.nixlore.dev>
In-Reply-To: <39743.rc190070058@nixpkgs.nixlore.dev>
References: <39743@nixpkgs.nixlore.dev> <39743.rc190070058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39743#discussion_r190089062
X-GitHub-Login: Ralith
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

I'll see if it's possible to get away with `-L` and `-isystem` for these. The approach taken here was based on the existing code and the expectations of the clang developers, but it isn't necessarily impossible to do otherwise. If it works out, how would I go about injecting them gracefully?

e: Wait, now I think I get what @Ericson2314 was suggesting. Will experiment.
