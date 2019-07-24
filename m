From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Wed, 24 Jul 2019 20:00:42 +0000
Message-ID: <65041.rc306995612@nixpkgs.nixlore.dev>
In-Reply-To: <65041.rc305609450@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev> <65041.rc305609450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#discussion_r306995612
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -72,6 +67,12 @@ in buildPythonPackage rec {
>    PYTORCH_BUILD_VERSION = version;
>    PYTORCH_BUILD_NUMBER = 0;
>  
> +  USE_FBGEMM = 0; # this can't build because of CMAKE downloads
> +  USE_MKLDNN = 0; # mkl with cuda is broken
> +  USE_NCCL = 0; # multigpu looks broken broken

Yes, unfortunately. I reviewed setup.py and will try using their bundled NCCL (via `USE_SYSTEM_NCCL=0`), also setting NCCL variables manually (`NCCL_ROOT_DIR`, `NCCL_LIB_DIR`, `NCCL_INCLUDE_DIR`), and making sure that `nccl.out` and `nccl.dev` are included.

None of these seem to work. You will quickly (<10m) get the following errors:
```
nvlink error   : Undefined reference to '_Z25ncclAllReduceRing_min_f32P14CollectiveArgs' in '/build/source/build/nccl/obj/collectives/device/functions.o' (target: sm_30)
nvlink error   : Undefined reference to '_Z27ncclAllReduceRingLL_min_f32P14CollectiveArgs' in '/build/source/build/nccl/obj/collectives/device/functions.o' (target: sm_30)
nvlink error   : Undefined reference to '_Z25ncclAllReduceTree_min_f32P14CollectiveArgs' in '/build/source/build/nccl/obj/collectives/device/functions.o' (target: sm_30)
nvlink error   : Undefined reference to '_Z27ncclAllReduceTreeLL_min_f32P14CollectiveArgs' in '/build/source/build/nccl/obj/collectives/device/functions.o' (target: sm_30)
nvlink error   : Undefined reference to '_Z25ncclAllReduceRing_min_f64P14CollectiveArgs' in '/build/source/build/nccl/obj/collectives/device/functions.o' (target: sm_30)
nvlink error   : Undefined reference to '_Z27ncclAllReduceRingLL_min_f64P14CollectiveArgs' in '/build/source/build/nccl/obj/collectives/device/functions.o' (target: sm_30)
nvlink error   : Undefined reference to '_Z25ncclAllReduceTree_min_f64P14CollectiveArgs' in '/build/source/build/nccl/obj/collectives/device/functions.o' (target: sm_30)
nvlink error   : Undefined reference to '_Z27ncclAllReduceTreeLL_min_f64P14CollectiveArgs' in '/build/source/build/nccl/obj/collectives/device/functions.o' (target: sm_30)
make[5]: *** [Makefile:68: /build/source/build/nccl/obj/collectives/device/devlink.o] Error 255
make[4]: *** [Makefile:44: /build/source/build/nccl/obj/collectives/device/colldevice.a] Error 2
make[4]: *** Waiting for unfinished jobs....
```
There are a lot of these undefined references, all coming from `/build/source/build/nccl/obj/collectives/device/functions.o`.
