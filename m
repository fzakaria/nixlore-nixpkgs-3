From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Fri, 15 Feb 2019 15:53:34 +0000
Message-ID: <53668.rc257288541@nixpkgs.nixlore.dev>
In-Reply-To: <53668.patch.77f454e35f36@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev> <53668.patch.77f454e35f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#discussion_r257288541
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/default.nix b/pkgs/development/compilers/llvm/5/default.nix
> @@ -23,6 +23,7 @@ let
>        ln -s "${cc}/lib/clang/${release_version}/include" "$rsrc"
>        ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
>        echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
> +      echo "--sysroot=${stdenv.cc.cc}" >> $out/nix-support/cc-cflags

Maybe this can work. But i think it should be cc not stdenv.cc.cc so that it comes from clang.
