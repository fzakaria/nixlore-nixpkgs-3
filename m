From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.{tensorflow,tensorflow-estimator,tensorflow-tensorboard}-2: Init at 2.0.0
Date: Fri, 27 Mar 2020 18:34:09 +0000
Message-ID: <83518.rc399465201@nixpkgs.nixlore.dev>
In-Reply-To: <83518.patch.a730888ce0c6@nixpkgs.nixlore.dev>
References: <83518@nixpkgs.nixlore.dev> <83518.patch.a730888ce0c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83518#discussion_r399465201
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6722,7 +6730,19 @@ in {
> [...]
> +    openssl = pkgs.openssl_1_1;
> +    inherit (pkgs.darwin.apple_sdk.frameworks) Foundation Security;
> +  };
> +
> +  tensorflow-build-2 = callPackage ../development/python-modules/tensorflow/2 {
>      cudaSupport = pkgs.config.cudaSupport or false;
>      inherit (pkgs.linuxPackages) nvidia_x11;
>      cudatoolkit = pkgs.cudatoolkit_10;

maybe there is some reason for packaging every single cudatoolkit version, but perhaps we should just rely on the top level one here, instead of a specific version
