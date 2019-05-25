From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage does not work with sandbox for projects with external dependencies
Date: Sat, 25 May 2019 21:06:04 +0000
Message-ID: <61760.c495948465@nixpkgs.nixlore.dev>
In-Reply-To: <61760@nixpkgs.nixlore.dev>
References: <61760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61760#issuecomment-495948465
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll test if tensorflow in particular builds when I get home ; maybe you have any smaller examples?

I do not have a smaller example – I am encountering this issue with a somewhat customised tensorflow derivation.

This is what en excerpt of my `buildBazelPackage` looks like:
```nix
buildBazelPackage rec {
    name = "libtensorflow-${version}";
    version = "1.12.0";
    src = fetchFromGitHub {
      owner = "tensorflow";
      repo = "tensorflow";
      rev = "v${version}";
      sha256 = "0sy0jc1fg7rg8rzxfzlgkfk40ng0f6s0snixy35h91naaw6ijb95";
    };

    nativeBuildInputs = [ swig which pypkgs.wheel pypkgs.scipy ];

    buildInputs = [
      jemalloc openmpi glibcLocales python_with_deps getopt pypkgs.bootstrapped-pip
    ];

    bazelTarget = [
        "//tensorflow/tools/pip_package:build_pip_package"
        # snip
    ];

    fetchAttrs = {
      inherit preConfigure;

      # Something about the tensorflow build scripts makes this step non-deterministic across machines
      sha256 = null;
      outputHashAlgo = null;

      configurePhase = ''
          runHook preConfigure
          ./configure
          runHook postConfigure
      '';

      preInstall = ''
          # Unnecessary and fails installPhase because of permissions.
          rm -rf $bazelOut/external/embedded_jdk
      '';
    };
    # snip
}
```
Then I run `nix-build my_packages.nix -A libtensorflow.deps` and get the following output:
```
these derivations will be built:
  /nix/store/klin934i2p6fb15l7hycfmykhjif8g46-libtensorflow-1.12.0-deps.drv
building '/nix/store/klin934i2p6fb15l7hycfmykhjif8g46-libtensorflow-1.12.0-deps.drv'...
unpacking sources
unpacking source archive /nix/store/1li83lwh7njipy70ipwg42c7w2i0q9ja-tensorflow-v1.12.0-src
source root is tensorflow-v1.12.0-src
patching sources
applying patch <snip>
configuring
patching script interpreter paths in configure
configure: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/a9i0a06gcs8w9fj9nghsl0b6vvqpzpi4-bash-4.4-p23/bin/bash"
Extracting Bazel installation...
WARNING: --batch mode is deprecated. Please instead explicitly shut down your Bazel server using the command "bazel shutdown".
You have bazel 0.16.1- (@non-git) installed.
Found possible Python library paths:
  /nix/store/1b4w41dwalbry5848f3i168lgx5fvx2z-python3-3.6.4-env/lib/python3.6/site-packages
Please input the desired Python library path to use.  Default is [/nix/store/1b4w41dwalbry5848f3i168lgx5fvx2z-python3-3.6.4-env/lib/python3.6/site-packages]
Do you wish to build TensorFlow with Apache Ignite support? [Y/n]: Apache Ignite support will be enabled for TensorFlow.

Do you wish to build TensorFlow with OpenCL SYCL support? [y/N]: No OpenCL SYCL support will be enabled for TensorFlow.

Do you wish to build TensorFlow with ROCm support? [y/N]: No ROCm support will be enabled for TensorFlow.

NCCL found at /nix/store/15nsj8jgcgzs8dg3c468sdf31gpc6q1m-cudatoolkit-9.0-nccl-2.3.7/lib/libnccl.so.2
Assuming NCCL header path is /nix/store/15nsj8jgcgzs8dg3c468sdf31gpc6q1m-cudatoolkit-9.0-nccl-2.3.7/lib/../include/nccl.h
Do you want to use clang as CUDA compiler? [y/N]: nvcc will be used as CUDA compiler.

Please specify the MPI toolkit folder. [Default is /nix/store/y661mhi6yqq959m65iw1rykkn0ydfjl3-openmpi-1.10.7]:

Preconfigured Bazel build configs. You can use any of the below by adding "--config=<>" to your build command. See tools/bazel.rc for more details.
        --config=mkl            # Build with MKL support.
        --config=monolithic     # Config for mostly static monolithic build.
        --config=gdr            # Build with GDR support.
        --config=verbs          # Build with libverbs support.
        --config=ngraph         # Build with Intel nGraph support.
Configuration finished
building
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
ERROR: error loading package '': Encountered error while reading extension file 'closure/defs.bzl': no such package '@io_bazel_rules_closure//closure': Error downloading [https://mirror.bazel.build/github.com/bazelbuild/rules_closure/archive/dbb96841cc0a5fb2664c37822803b06dab20c7d1.tar.gz, https://github.com/bazelbuild/rules_closure/archive/dbb96841cc0a5fb2664c37822803b06dab20c7d1.tar.gz] to /build/output/external/io_bazel_rules_closure/dbb96841cc0a5fb2664c37822803b06dab20c7d1.tar.gz: All mirrors are down: [Unknown host: github.com, Unknown host: mirror.bazel.build]
builder for '/nix/store/klin934i2p6fb15l7hycfmykhjif8g46-libtensorflow-1.12.0-deps.drv' failed with exit code 2
error: build of '/nix/store/klin934i2p6fb15l7hycfmykhjif8g46-libtensorflow-1.12.0-deps.drv' failed
```
Running `sudo nix-build --option sandbox false packages.nix -A libtensorflow.deps` works perfectly fine. So I’m fairly confident that my description of the issue is accurate.
