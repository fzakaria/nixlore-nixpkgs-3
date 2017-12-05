From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multilib-capable clang, multilib tests
Date: Tue, 05 Dec 2017 13:17:59 +0000
Message-ID: <32215.rc154941063@nixpkgs.nixlore.dev>
In-Reply-To: <32215.rc154810817@nixpkgs.nixlore.dev>
References: <32215@nixpkgs.nixlore.dev> <32215.rc154810817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32215#discussion_r154941063
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5581,6 +5581,21 @@ with pkgs;
> [...]
> +  llvm-multi = llvmPkgs:
> +    if system == "x86_64-linux" then
> +      callPackages ../development/compilers/llvm/multi.nix {
> +        gcc32 = pkgsi686Linux.gcc;
> +        gcc64 = pkgs.gcc;
> +        llvmPackages = llvmPkgs;
> +      }
> +    else throw "Multilib ${cc.name} not supported on '${system}'";

Eep, good catch!
