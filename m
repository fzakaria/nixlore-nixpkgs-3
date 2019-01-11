From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Fri, 11 Jan 2019 17:11:31 +0000
Message-ID: <53668.rc247190081@nixpkgs.nixlore.dev>
In-Reply-To: <53668.rc246179776@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev> <53668.rc246179776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#discussion_r247190081
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/default.nix b/pkgs/development/compilers/llvm/7/default.nix
> @@ -23,6 +23,7 @@ let
>        ln -s "${cc}/lib/clang/${release_version}/include" "$rsrc"
>        ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
>        echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
> +      echo "--sysroot=${tools.clang-unwrapped.gcc}" >> $out/nix-support/cc-cflags

Currently `libstdc++` is given by the sysroot; if we want to change that behaviour maybe it should go in a separate PR?
