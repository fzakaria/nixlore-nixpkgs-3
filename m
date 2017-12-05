From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multilib-capable clang, multilib tests
Date: Tue, 05 Dec 2017 13:23:29 +0000
Message-ID: <32215.rc154942422@nixpkgs.nixlore.dev>
In-Reply-To: <32215.rc154906025@nixpkgs.nixlore.dev>
References: <32215@nixpkgs.nixlore.dev> <32215.rc154906025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32215#discussion_r154942422
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5581,6 +5581,21 @@ with pkgs;
> [...]
> +      }
> +    else throw "Multilib ${cc.name} not supported on '${system}'";
> +
> +  gccMultiStdenv = overrideCC stdenv gcc_multi;
> +  clangMultiStdenv = llvmMultiPackages.stdenv;
> +  llvmMultiPackages_4 = llvm-multi llvmPackages_4;
> +  llvmMultiPackages_5 = llvm-multi llvmPackages_5;
> +  llvmMultiPackages = llvm-multi llvmPackages;

Good call, the name reflects my original intention while working on this... which as you very rightly point out is no longer a reasonable name for the result.

I'm opt'ing to have multi.nix return the wrapped clang-- this parallels the wrapCCMulti code and makes it possible/easy for users to install a multilib-capable clang.
