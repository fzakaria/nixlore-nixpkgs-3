From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch-0.4.1 fails to build
Date: Thu, 18 Oct 2018 16:26:19 +0000
Message-ID: <48158.c431074601@nixpkgs.nixlore.dev>
In-Reply-To: <48158@nixpkgs.nixlore.dev>
References: <48158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48158#issuecomment-431074601
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that works for pytorch but not for pytorchWithCuda:
```
$ nix --option sandbox false run "(with import <nixpkgs> {}; python3.withPackages (ps: [ ps.pytorchWithCuda ]))"
builder for '/nix/store/ri8mbh8bv41glx42fld5aac6gc99qrwi-python3.6-pytorch-0.4.1.drv' failed with exit code 1; last 10 log lines:
  CMake Error at caffe2_gpu_generated_THCTensorMathPointwiseByte.cu.o.Release.cmake:279 (message):
    Error generating file
    /tmp/nix-build-python3.6-pytorch-0.4.1.drv-2/source/build/caffe2/CMakeFiles/caffe2_gpu.dir/__/aten/src/THC/generated/./caffe2_gpu_generated_THCTensorMathPointwiseByte.cu.o

  make[2]: *** [caffe2/CMakeFiles/caffe2_gpu.dir/build.make:219: caffe2/CMakeFiles/caffe2_gpu.dir/__/aten/src/THC/generated/caffe2_gpu_generated_THCTensorMathPointwiseByte.cu.o] Error 1
  make[2]: *** Waiting for unfinished jobs....
  make[1]: *** [CMakeFiles/Makefile2:968: caffe2/CMakeFiles/caffe2_gpu.dir/all] Error 2
  make: *** [Makefile:141: all] Error 2
  Failed to run 'bash tools/build_pytorch_libs.sh --use-cuda --use-nnpack nccl caffe2 nanopb libshm gloo THD c10d'
cannot build derivation '/nix/store/l6asaxaq4smnqycxyvvgl59dkqghziiz-python3-3.6.6-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/l6asaxaq4smnqycxyvvgl59dkqghziiz-python3-3.6.6-env.drv' failed
```
I tried using nixos-unstable and the PR #46562 but I got the same error.
Any idea ?
