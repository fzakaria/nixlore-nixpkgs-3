From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Tue, 08 Jan 2019 22:38:51 +0000
Message-ID: <53668.rc246179776@nixpkgs.nixlore.dev>
In-Reply-To: <53668.patch.77f454e35f36@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev> <53668.patch.77f454e35f36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#discussion_r246179776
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

`clang-unwrapped.gcc` is only valid linux with a gcc compiler if it needs to point to that then it must be conditionalized properly and same with the line below actually https://github.com/NixOS/nixpkgs/blob/cd8c1a40536886114c417d5cab357e059ac41505/pkgs/build-support/cc-wrapper/default.nix#L47-L48

How does this relate to the `-isystem` flags set in the stdenv?
