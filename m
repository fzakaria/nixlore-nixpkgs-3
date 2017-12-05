From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multilib-capable clang, multilib tests
Date: Tue, 05 Dec 2017 10:38:54 +0000
Message-ID: <32215.rc154906025@nixpkgs.nixlore.dev>
In-Reply-To: <32215.patch.9d8f9b2e531b@nixpkgs.nixlore.dev>
References: <32215@nixpkgs.nixlore.dev> <32215.patch.9d8f9b2e531b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32215#discussion_r154906025
X-GitHub-Login: orivej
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

Again, `llvmMultiPackages` does not look like a good name since it provides just `clang` and `stdenv`; and it is not clear that it should provide `clang` because it will be unused and is accessible as `stdenv.cc`.
