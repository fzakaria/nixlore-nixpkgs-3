From: "jmillerpdt" <jmillerpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Wed, 02 Oct 2019 17:37:35 +0000
Message-ID: <65041.rc330680775@nixpkgs.nixlore.dev>
In-Reply-To: <65041.rc330674100@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.rc330674100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r330680775
X-GitHub-Login: jmillerpdt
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

@stites are you just trying to work around the fact tensorflow has not yet picked up the ability to compile with MKL? (#69454).  The bazel issue that required tensorboard to be downloaded from wheel is closed, so perhaps tensorboard can now be built with a matching numpy in a similar manner rather than conflicting.
