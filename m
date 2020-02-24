From: "allentian" <allentian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow: command line flags not recognized by Bazel 2.0
Date: Mon, 24 Feb 2020 02:46:26 +0000
Message-ID: <77771.c590150752@nixpkgs.nixlore.dev>
In-Reply-To: <77771@nixpkgs.nixlore.dev>
References: <77771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77771#issuecomment-590150752
X-GitHub-Login: allentian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am suffering from the similar issue. Now I am using nix package revison d097edb4bbee4d3efc96481f473f38819e85f421 and the building error is
```
configure: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x7hj5hp24flxbx6jnnws5rnjs31g0ybw-bash-4.4-p23/bin/bash"
Extracting Bazel installation...
You have bazel 2.0.0- (@non-git) installed.
Do you wish to build TensorFlow with OpenCL SYCL support? [y/N]: No OpenCL SYCL support will be enabled for TensorFlow.

Do you wish to build TensorFlow with ROCm support? [y/N]: No ROCm support will be enabled for TensorFlow.

Do you wish to build TensorFlow with TensorRT support? [y/N]: No TensorRT support will be enabled for TensorFlow.

Found CUDA 10.2 in:
    /nix/store/qf92vhg199g1hiz7snargyvgdx3ric3i-cudatoolkit-10.2.89-merged/lib
    /nix/store/qf92vhg199g1hiz7snargyvgdx3ric3i-cudatoolkit-10.2.89-merged/include
Found cuDNN 7 in:
    /nix/store/v0f99k56xzvgnc183vjq9p9whlqkj4fh-cudatoolkit-10.1-cudnn-7.6.3/lib64
    /nix/store/v0f99k56xzvgnc183vjq9p9whlqkj4fh-cudatoolkit-10.1-cudnn-7.6.3/include


Do you want to use clang as CUDA compiler? [y/N]: nvcc will be used as CUDA compiler.

Please specify the MPI toolkit folder. [Default is /nix/store/f1c9zf9j4731jha01zxbh3rwiiyv405z-openmpi-4.0.2]:

Please specify optimization flags to use during compilation when bazel option "--config=opt" is specified [Default is -march=native -Wno-sign-compare]:

Would you like to interactively configure ./WORKSPACE for Android builds? [y/N]: Not configuring the WORKSPACE for Android builds.

Preconfigured Bazel build configs. You can use any of the below by adding "--config=<>" to your build command. See .bazelrc for more details.
        --config=mkl            # Build with MKL support.
        --config=monolithic     # Config for mostly static monolithic build.
        --config=gdr            # Build with GDR support.
        --config=verbs          # Build with libverbs support.
        --config=ngraph         # Build with Intel nGraph support.
        --config=numa           # Build with NUMA support.
        --config=dynamic_kernels        # (Experimental) Build kernels into separate shared objects.
        --config=v2             # Build TensorFlow 2.x instead of 1.x.
Preconfigured Bazel build configs to DISABLE default on features:
        --config=noaws          # Disable AWS S3 filesystem support.
        --config=nogcp          # Disable GCP support.
        --config=nohdfs         # Disable HDFS support.
        --config=noignite       # Disable Apache Ignite support.
        --config=nokafka        # Disable Apache Kafka support.
        --config=nonccl         # Disable NVIDIA NCCL support.
Configuration finished
building
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
ERROR: Unrecognized option: --incompatible_use_native_patch=false
builder for '/nix/store/w08zmr8isfmc179nqkp6c6c5vyqcw8rd-tensorflow-gpu-1.15.0-deps.drv' failed with exit code 2
cannot build derivation '/nix/store/1c0jy172k32hny3lglv54garga4yrbmh-tensorflow-gpu-1.15.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cnhlklvjnrwnhpkc1fxbzjsvppml93vc-python3.7-tensorflow-gpu-1.15.0.drv': 1 dependencies couldn't be built
```
