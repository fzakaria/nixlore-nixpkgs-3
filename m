From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvm: factor out compiler-rt, fix libstdcxxStdenv sanitizer headers
Date: Tue, 22 May 2018 22:14:35 +0000
Message-ID: <39743.rc190070058@nixpkgs.nixlore.dev>
In-Reply-To: <39743.patch.16da44b5c115@nixpkgs.nixlore.dev>
References: <39743@nixpkgs.nixlore.dev> <39743.patch.16da44b5c115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39743#discussion_r190070058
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

Anyone have details about this?

Also discussed elsewhere in this PR (https://github.com/NixOS/nixpkgs/pull/39743#discussion_r189405952) -- I'd just like to know about the issues, as it'd be awfully nice to not have to link these bits over... (perhaps combined with a wrapper or so).
