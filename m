From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Wed, 09 Jan 2019 17:18:23 +0000
Message-ID: <53668.rc246468046@nixpkgs.nixlore.dev>
In-Reply-To: <53668.rc246179776@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev> <53668.rc246179776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#discussion_r246468046
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/default.nix b/pkgs/development/compilers/llvm/7/default.nix
> @@ -23,6 +23,7 @@ let
>        ln -s "${cc}/lib/clang/${release_version}/include" "$rsrc"
>        ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
>        echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
> +      echo "--sysroot=${tools.clang-unwrapped.gcc}" >> $out/nix-support/cc-cflags

It's the default, the variables are configured by the libc++ / libstdcxxHook hooks instead. I'm pretty sure we could actually get rid of this attribute now.

However doesn't this change have the problem you mentioned and break `libcxxStdenv` then? Whether libstdc++ or libc++ should be used and what version is determined by the `extraPackages` added to the cc-wrapper. In it's current form, if I'm not mistaken, this change would result in llvmPackages_7.stdenv using a --sysroot that points to llvmPackages_5.clang-unwrapped (default stdenv on darwin) which doesn't seem right to me.

https://github.com/NixOS/nixpkgs/blob/ec3e81beafacce0088baf50c116a26460000c012/pkgs/development/compilers/llvm/7/default.nix#L54
https://github.com/NixOS/nixpkgs/blob/ec3e81beafacce0088baf50c116a26460000c012/pkgs/development/compilers/llvm/7/default.nix#L63-L64
