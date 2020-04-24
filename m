From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Fri, 24 Apr 2020 02:03:30 +0000
Message-ID: <75827.rc414239457@nixpkgs.nixlore.dev>
In-Reply-To: <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r414239457
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -174,33 +201,44 @@ in buildPythonPackage rec {
>      ninja
>    ] ++ lib.optionals cudaSupport [ cudatoolkit_joined ];
>  
> -  buildInputs = [
> -    numpy.blas
> -  ] ++ lib.optionals cudaSupport [ cudnn magma nccl ]
> +  buildInputs = [(if mklSupport then mkl else openblas)]

```suggestion
  buildInputs = [ blas ]
```
