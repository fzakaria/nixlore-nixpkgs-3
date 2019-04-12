From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm8: support c++ in cross case
Date: Fri, 12 Apr 2019 02:00:17 +0000
Message-ID: <59338.rc274737505@nixpkgs.nixlore.dev>
In-Reply-To: <59338.patch.6794b0165846@nixpkgs.nixlore.dev>
References: <59338@nixpkgs.nixlore.dev> <59338.patch.6794b0165846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59338#discussion_r274737505
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/8/default.nix b/pkgs/development/compilers/llvm/8/default.nix
> @@ -78,48 +78,78 @@ let
> [...]
>      lldb = callPackage ./lldb.nix {};
>  
> +    # Below, is the LLVM bootstrapping logic. It handles building a
> +    # fully LLVM toolchain from scratch. No GCC toolchain should be
> +    # pulled in. As a consequence, it is very quick to build different
> +    # targets provided by LLVM and we can also build for what GCC
> +    # doesn’t support like LLVM. Probably we should move to some other
> +    # file.

If we have `libc`, `libcxx`, `librt`, and `libunwind` attributes in cc-wrapper, I think most of this logic could move there even though some it is clang-specific.
