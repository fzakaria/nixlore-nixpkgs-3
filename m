From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: add openblas support
Date: Sun, 25 Jun 2017 10:02:01 +0000
Message-ID: <26733.rc123894940@nixpkgs.nixlore.dev>
In-Reply-To: <26733.rc123894500@nixpkgs.nixlore.dev>
References: <26733@nixpkgs.nixlore.dev> <26733.rc123894500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26733#discussion_r123894940
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
> @@ -15,6 +15,7 @@
>  , enableFfmpeg    ? false, ffmpeg
>  , enableGStreamer ? false, gst_all_1
>  , enableEigen     ? false, eigen
> +, enableOpenblas  ? false, openblas

The default implementation of blas/lapack is not optimized. Using openblas (or atlas) greatly improves performance. 

Ceres-solver may also benefit from this (http://ceres-solver.org/installation.html#dependencies):
> On UNIX OSes other than Mac OS X we recommend ATLAS, which includes BLAS and LAPACK routines. It is also possible to use OpenBLAS. 

So maybe openblas should be enable in opencv.
