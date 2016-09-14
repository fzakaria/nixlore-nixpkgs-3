From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghdl: add support for llvm backend
Date: Wed, 14 Sep 2016 22:02:23 +0000
Message-ID: <18566.rc78851812@nixpkgs.nixlore.dev>
In-Reply-To: <18566.patch.ecbf44485b3a@nixpkgs.nixlore.dev>
References: <18566@nixpkgs.nixlore.dev> <18566.patch.ecbf44485b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18566#discussion_r78851812
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4703,7 +4703,13 @@ in
>      profiledCompiler = false;
>    });
>  
> -  ghdl_mcode = callPackage ../development/compilers/ghdl { };
> +  ghdl_mcode = callPackage ../development/compilers/ghdl {
> +    flavour = "mcode";

If you add `stdenv = stdenv_32bit;` line here, you should be able to build the package on x86_64 linux.
