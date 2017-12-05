From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multilib-capable clang, multilib tests
Date: Tue, 05 Dec 2017 13:21:13 +0000
Message-ID: <32215.rc154941874@nixpkgs.nixlore.dev>
In-Reply-To: <32215.rc154905338@nixpkgs.nixlore.dev>
References: <32215@nixpkgs.nixlore.dev> <32215.rc154905338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32215#discussion_r154941874
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5581,6 +5581,21 @@ with pkgs;
> [...]
> +        llvmPackages = llvmPkgs;
> +      }
> +    else throw "Multilib ${cc.name} not supported on '${system}'";
> +
> +  gccMultiStdenv = overrideCC stdenv gcc_multi;
> +  clangMultiStdenv = llvmMultiPackages.stdenv;
> +  llvmMultiPackages_4 = llvm-multi llvmPackages_4;
> +  llvmMultiPackages_5 = llvm-multi llvmPackages_5;

Okay.  We could perhaps alternatively test these as well (at least using same basic test added in this PR), but maybe it's better to wait until someone requests this or there are in-tree uses.
