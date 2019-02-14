From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Thu, 14 Feb 2019 22:32:48 +0000
Message-ID: <55750.rc257040275@nixpkgs.nixlore.dev>
In-Reply-To: <55750.rc257007450@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev> <55750.rc257007450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#discussion_r257040275
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/7/bintools.nix b/pkgs/development/compilers/llvm/7/bintools.nix
> @@ -0,0 +1,19 @@
> [...]
> +     ln -s $prog $out/bin/${prefix}$(basename $prog)
> +   done
> +   for prog in ${llvm}/bin/*; do
> +     ln -s $prog $out/bin/${prefix}$(echo $(basename $prog) | sed -e "s|llvm-||")
> +     ln -sf $prog $out/bin/${prefix}$(basename $prog)
> +   done
> +   rm -f $out/bin/${prefix}cat
> +   ln -s ${lld}/bin/lld $out/bin/${prefix}ld

Yeah that probably would be better. Even just listing out all of the utilities here like we do in https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/darwin/binutils/default.nix would be helpful. This is actually originally from wasm-cross here:

https://github.com/WebGHC/wasm-cross/blob/master/llvm-head/default.nix#L58-L82

but I think that change would be a good idea.
