From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] all-packages.nix: move defaults to package files continues^2
Date: Tue, 19 Feb 2019 05:28:18 +0000
Message-ID: <56026.rc257894406@nixpkgs.nixlore.dev>
In-Reply-To: <56026.patch.31aa884b7f91@nixpkgs.nixlore.dev>
References: <56026@nixpkgs.nixlore.dev> <56026.patch.31aa884b7f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56026#discussion_r257894406
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/caffe/default.nix b/pkgs/applications/science/math/caffe/default.nix
> @@ -13,8 +13,8 @@
>  , Accelerate, CoreGraphics, CoreVideo
>  , lmdbSupport ? true, lmdb
>  , leveldbSupport ? true, leveldb, snappy
> -, cudaSupport ? stdenv.isLinux, cudatoolkit
> -, cudnnSupport ? false, cudnn ? null
> +, cudaSupport ? config.cudaSupport or false, cudatoolkit
> +, cudnnSupport ? cudaSupport, cudnn ? null

Do you want to change the default on Linux here? Given it is Deep Learning, running it CPU-only might be too painful to be useful…
