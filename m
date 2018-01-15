From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix cross compilation
Date: Mon, 15 Jan 2018 18:39:38 +0000
Message-ID: <33813.rc161591652@nixpkgs.nixlore.dev>
In-Reply-To: <33813.patch.7bb3a044be38@nixpkgs.nixlore.dev>
References: <33813@nixpkgs.nixlore.dev> <33813.patch.7bb3a044be38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813#discussion_r161591652
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -239,34 +231,25 @@ in
> [...]
> +stdenv.mkDerivation ((drvAttrs config hostPlatform.platform kernelPatches configfile) // {
>    name = "linux-${version}";
>  
>    enableParallelBuilding = true;
>  
> -  nativeBuildInputs = [ perl bc nettools openssl gmp libmpc mpfr ]
> -      ++ optional (stdenv.platform.kernelTarget == "uImage") ubootTools
> +  nativeBuildInputs = [ perl bc nettools openssl gmp libmpc mpfr buildPackages.stdenv.cc ]

buildPackages.stdenv.cc should again be a depsBuildBuild.
