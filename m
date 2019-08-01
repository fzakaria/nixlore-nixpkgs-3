From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Thu, 01 Aug 2019 17:56:46 +0000
Message-ID: <53668.rc309823986@nixpkgs.nixlore.dev>
In-Reply-To: <53668.rc257288541@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev> <53668.rc257288541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#discussion_r309823986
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

Hmm... The wrapper should have handling for this through ```default_cxx_stdlib_compile```. Is that maybe not working as expected:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/default.nix#L48

My concern with using ```stdenv``` here is it pull in the parent's stdenv which could mess up things like cross compilation. But I definitely want to find a way to get rid of the ```--gcc-toolchain``` thing in the future, so perhaps we can handle them together.
