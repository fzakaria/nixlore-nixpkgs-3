From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: 1.3.1 -> 1.4.1
Date: Fri, 09 Feb 2018 16:21:16 +0000
Message-ID: <34420.rc167275079@nixpkgs.nixlore.dev>
In-Reply-To: <34420.r95475367@nixpkgs.nixlore.dev>
References: <34420@nixpkgs.nixlore.dev> <34420.r95475367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34420#discussion_r167275079
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21735,11 +21735,10 @@ EOF
> [...]
>    tensorflow = callPackage ../development/python-modules/tensorflow rec {
> -    bazel = pkgs.bazel_0_4;
>      cudaSupport = pkgs.config.cudaSupport or false;
>      inherit (pkgs.linuxPackages) nvidia_x11;
> -    cudatoolkit = pkgs.cudatoolkit8;
> -    cudnn = pkgs.cudnn6_cudatoolkit8;
> +    cudatoolkit = pkgs.cudatoolkit9;
> +    cudnn = pkgs.cudnn_cudatoolkit9;

I had to remove these entirely so my darwin build goes through.
