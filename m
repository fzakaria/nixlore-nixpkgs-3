From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Fri, 11 Jan 2019 17:03:08 +0000
Message-ID: <53668.rc247187592@nixpkgs.nixlore.dev>
In-Reply-To: <53668.rc246179776@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev> <53668.rc246179776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#discussion_r247187592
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

I've tested this (on Linux) and I don't believe it breaks `libcxxStdlib`.  It puts `libstdc++` on the library search path to be sure, but ultimately which stdlib is linked in is controlled by `-stdlib` as it's always been.

I'm less sure about Darwin and I don't have a system to test on, but on Linux `llvmPackages_7.stdenv` still gets the gcc sysroot.  Does Darwin use `libcxxStdenv` by default?  If that's so then I think it's also fine.  I think the default sysroot is `/`, so this shouldn't break anything pure — in the worst case it adds the gcc libraries (including `libstdc++`) to the library search path, which are not necessary because they're not going to be linked in.  But I don't think anything even gains gcc as an input that didn't have it before — if the toolchain `isGNU` then `cc` refers to a gcc that's already pulled in as `clang-unwrapped.gcc`, and otherwise it refers to `clang` itself I guess, which is fine since we're not going to be relying on `libstdc++`.
