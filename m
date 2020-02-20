From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Thu, 20 Feb 2020 15:53:26 +0000
Message-ID: <75827.rc382090179@nixpkgs.nixlore.dev>
In-Reply-To: <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r382090179
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -35,9 +35,8 @@ assert !(openMPISupport && cudaSupport) || matchesCudatoolkit openmpi;
>  assert !cudaSupport || matchesCudatoolkit magma;
>  
>  # confirm that mkl is sync'd across dependencies
> -assert !mklSupport || mkl != null;
>  assert !(mklSupport && cudaSupport) || matchesMkl magma;
> -assert !mklSupport || (numpy.blasImplementation == "mkl" && numpy.blas == mkl);
> +assert (mklSupport && mkl != null) || openblas != null;

Why have these assertions changed? I ran into a hairy situation trying to use this with a `numpy` with `mkl`.
