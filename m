From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: correct propagation of NIX_BUILD_CORES
Date: Thu, 12 Apr 2018 23:00:58 +0000
Message-ID: <38869.rc181246628@nixpkgs.nixlore.dev>
In-Reply-To: <38869.rc181223147@nixpkgs.nixlore.dev>
References: <38869@nixpkgs.nixlore.dev> <38869.rc181223147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38869#discussion_r181246628
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -62,6 +63,13 @@ stdenv.mkDerivation {
>                  ++ optional (targets != []) "--target=${target}"
>                  ++ optional (!forceBundledLLVM) "--llvm-root=${llvmShared}";
>  
> +  # The boostrap.py will generated a Makefile that then executes the build.
> +  # The BOOTSTRAP_ARGS used by this Makefile must include all flags to pass
> +  # to the bootstrap builder.
> +  postConfigure = ''
> +    substituteInPlace Makefile --replace 'BOOTSTRAP_ARGS :=' 'BOOTSTRAP_ARGS := --jobs $(NIX_BUILD_CORES)'

Understood.

I did try this change using a simple `JOBS` env variable. No such luck. Patching `Makefile.in` is the only version I can get to work as expected.
