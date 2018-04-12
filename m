From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: correct propagation of NIX_BUILD_CORES
Date: Thu, 12 Apr 2018 22:56:14 +0000
Message-ID: <38869.rc181245887@nixpkgs.nixlore.dev>
In-Reply-To: <38869.rc181223147@nixpkgs.nixlore.dev>
References: <38869@nixpkgs.nixlore.dev> <38869.rc181223147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38869#discussion_r181245887
X-GitHub-Login: LnL7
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

I was asking about llvm specifically because I noticed that it does indeed use more resources than it's supposed to.
