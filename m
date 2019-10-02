From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Wed, 02 Oct 2019 17:23:31 +0000
Message-ID: <65041.rc330674100@nixpkgs.nixlore.dev>
In-Reply-To: <65041.patch.ef8736e86e20@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.patch.ef8736e86e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r330674100
X-GitHub-Login: jonringer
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

Generally you want to avoid propagating different versions of the same library, there might be a scenario where a user will have a pytorch + pyproj environment in which they both use numpy. The numpy dependency from both of those packages will be put on PYTHONPATH, and you can't guarentee the order in which they get traversed. So you may end up in a scenario where you dont have mkl support.

If this was an application, you could override the python package set, and then your dependencies should inherit the overrided packages transitively.
