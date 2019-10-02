From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Wed, 02 Oct 2019 18:40:42 +0000
Message-ID: <65041.rc330709318@nixpkgs.nixlore.dev>
In-Reply-To: <65041.rc330674100@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.rc330674100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r330709318
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -73,38 +143,83 @@ in buildPythonPackage rec {
> [...]
> +    my_numpy.blas
> +  ] ++ lib.optionals cudaSupport [ cudnn my_magma nccl ]
>      ++ lib.optionals stdenv.isLinux [ numactl ];
>  
>    propagatedBuildInputs = [
>      cffi
> -    numpy
> +    my_numpy

yeah, sorry I introduced this pattern as a newbie crutch :grimacing:. I think the better place to do this is with overrides on `callPackage`? E.g. https://github.com/NixOS/nixpkgs/blob/8cd5aa8a82367eeedbd0261f6d040a106e2a844a/pkgs/top-level/all-packages.nix#L7565
