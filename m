From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghdl: add support for llvm backend
Date: Fri, 16 Sep 2016 19:44:19 +0000
Message-ID: <18566.rc79238158@nixpkgs.nixlore.dev>
In-Reply-To: <18566.rc78851812@nixpkgs.nixlore.dev>
References: <18566@nixpkgs.nixlore.dev> <18566.rc78851812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18566#discussion_r79238158
X-GitHub-Login: vcunat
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

Better use `callPackage_i686` c61d3730.
