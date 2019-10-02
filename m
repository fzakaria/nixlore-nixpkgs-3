From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Wed, 02 Oct 2019 18:16:00 +0000
Message-ID: <65041.rc330698128@nixpkgs.nixlore.dev>
In-Reply-To: <65041.rc330674100@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.rc330674100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r330698128
X-GitHub-Login: stites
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

This was a pattern introduced prior to this PR -- I definitely feel this pain when working on personal projects. Before replicating this pattern in both magma (for mkl) and openMPI (for cuda) I recall reviewing a PR where someone said this was the right course of action. I'd be happy to change it, though, as it did cause some headaches in the beginning.

Ideally, I'd like to trigger a warning that says something like "building with mklSupport, but magma and/or numpy have not been built with mkl." I'm not sure how to do this, though... Maybe just a loud echo in the build phase? openMPISupport can be added to the assert statements.
