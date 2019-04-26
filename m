From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: Move cudatoolkit to nativeBuildInputs
Date: Fri, 26 Apr 2019 14:53:46 +0000
Message-ID: <60002.c487086380@nixpkgs.nixlore.dev>
In-Reply-To: <60002@nixpkgs.nixlore.dev>
References: <60002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60002#issuecomment-487086380
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried your patch, but unfortunately the build did not go through. Here is the tail of the build:

```
[ 79%] Building CXX object caffe2/CMakeFiles/caffe2_gpu.dir/queue/queue_ops_gpu.cc.o
[ 80%] Building CXX object caffe2/CMakeFiles/caffe2_gpu.dir/sgd/iter_op_gpu.cc.o
[ 80%] Building CXX object caffe2/CMakeFiles/caffe2_gpu.dir/sgd/learning_rate_op_gpu.cc.o
[ 80%] Linking CXX shared library ../lib/libcaffe2_gpu.so
impure path `/usr/local/cuda/lib/libcudnn.so.7' used in link
collect2: error: ld returned 1 exit status
make[2]: *** [caffe2/CMakeFiles/caffe2_gpu.dir/build.make:4687: lib/libcaffe2_gpu.so] Error 1
make[1]: *** [CMakeFiles/Makefile2:5422: caffe2/CMakeFiles/caffe2_gpu.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
setup.py::build_deps::run()
Failed to run 'bash ../tools/build_pytorch_libs.sh --use-cuda --use-nnpack --use-mkldnn --use-qnnpack caffe2'
builder for '/nix/store/i5n4iqqk9kzkhhn4a8v4bnm3b00f3k64-python3.7-pytorch-1.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/5mhc9w2bi01f0p1jpb0j8fc9hp76pziy-python3-3.7.3-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5mhc9w2bi01f0p1jpb0j8fc9hp76pziy-python3-3.7.3-env.drv' failed
```
