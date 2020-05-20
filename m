From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: 10.0.0 -> 10.0.1
Date: Wed, 20 May 2020 10:42:58 +0000
Message-ID: <88248.rc427912666@nixpkgs.nixlore.dev>
In-Reply-To: <88248.rc427911146@nixpkgs.nixlore.dev>
References: <88248@nixpkgs.nixlore.dev> <88248.rc427911146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88248#discussion_r427912666
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/10/default.nix b/pkgs/development/compilers/llvm/10/default.nix
> @@ -5,13 +5,25 @@
> [...]
> -  version = release_version; # differentiating these (variables) is important for rc's
> +  release_version = "10.0.1";
> +  candidate = "rc1";
> +  version = "${release_version}-${candidate}"; # differentiating these (variables) is important for RCs
>    targetConfig = stdenv.targetPlatform.config;
>  
> -  fetch = name: sha256: fetchurl {
> -    url = "https://github.com/llvm/llvm-project/releases/download/llvmorg-${release_version}/${name}-${version}.src.tar.xz";

My wild guess would be, because originally the code was distributed over multiple repositories.
