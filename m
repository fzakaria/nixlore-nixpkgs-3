From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Sat, 16 Feb 2019 00:15:44 +0000
Message-ID: <53668.rc257431185@nixpkgs.nixlore.dev>
In-Reply-To: <53668.rc257288541@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev> <53668.rc257288541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#discussion_r257431185
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/default.nix b/pkgs/development/compilers/llvm/5/default.nix
> @@ -23,6 +23,7 @@ let
>        ln -s "${cc}/lib/clang/${release_version}/include" "$rsrc"
>        ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
>        echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
> +      echo "--sysroot=${stdenv.cc.cc}" >> $out/nix-support/cc-cflags

Long-term I'd rather patch out the compiled-in search paths altogether and figure out a better way to switch between C++ stdlibs. As stands, though, this patch is designed to preserve the existing behaviour of finding gcc via the sysroot and using that to pick up libstdc++. Setting the sysroot to (clang) `cc`, or indeed any valid path, will fix the purity issue, but breaks any builds that expect `clang++` to work out of the box — all C++ programs will need to explicitly include their stdlib as a dependency. Currently `libstdc++` is found by `--gcc-toolchain`, but setting `--sysroot` overrides that, so we just put it back by explicitly setting the sysroot to gcc.
