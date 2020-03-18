From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Misc fixes for armv6 bare metal cross
Date: Wed, 18 Mar 2020 21:26:50 +0000
Message-ID: <82882.rc394649290@nixpkgs.nixlore.dev>
In-Reply-To: <82882.patch.bc054004ac04@nixpkgs.nixlore.dev>
References: <82882@nixpkgs.nixlore.dev> <82882.patch.bc054004ac04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82882#discussion_r394649290
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/default.nix b/pkgs/development/compilers/llvm/5/default.nix
> @@ -23,7 +23,7 @@ let
>        ln -s "${cc}/lib/clang/${release_version}/include" "$rsrc"
>        ln -s "${targetLlvmLibraries.compiler-rt.out}/lib" "$rsrc/lib"
>        echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
> -    '' + stdenv.lib.optionalString stdenv.targetPlatform.isLinux ''
> +    '' + stdenv.lib.optionalString (stdenv.targetPlatform.isLinux && tools.clang-unwrapped ? gcc && !(stdenv.targetPlatform.useLLVM or false)) ''

I still don't really understand the use for `clang.gcc` if clang was built using gcc isn't it equivalent to `stdenv.cc.cc`? It would be nice not to have that conditional attribute IMHO.
