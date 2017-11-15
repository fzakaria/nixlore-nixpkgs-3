From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for CUDA and Tensorflow update
Date: Wed, 15 Nov 2017 12:53:07 +0000
Message-ID: <31507.c344583465@nixpkgs.nixlore.dev>
In-Reply-To: <31507@nixpkgs.nixlore.dev>
References: <31507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31507#issuecomment-344583465
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I could not build tensorflow/cuda with this PR. Here is the tail of the log:

```
Extracting Bazel installation...
You have bazel 0.7.0- (@non-git) installed.
Do you wish to build TensorFlow with jemalloc as malloc support? [Y/n]: jemalloc as malloc support will be enabled for TensorFlow.

Do you wish to build TensorFlow with Amazon S3 File System support? [Y/n]: Amazon S3 File System support will be enabled for TensorFlow.

Do you wish to build TensorFlow with GDR support? [y/N]: No GDR support will be enabled for TensorFlow.

Do you wish to build TensorFlow with VERBS support? [y/N]: No VERBS support will be enabled for TensorFlow.

Do you wish to build TensorFlow with OpenCL support? [y/N]: No OpenCL support will be enabled for TensorFlow.

Do you want to use clang as CUDA compiler? [y/N]: nvcc will be used as CUDA compiler.

Please specify the MPI toolkit folder. [Default is /nix/store/ky47lxj3wdzij8lc8hz5gx3sx04247yh-openmpi-1.10.7]: 

Add "--config=mkl" to your bazel command to build with MKL support.
Please note that MKL on MacOS or windows is still not supported.
If you would like to use a local MKL instead of downloading, please set the environment variable "TF_MKL_ROOT" every time before build.
Configuration finished
building
...........
WARNING: Config values are not defined in any .rc file: opt, cuda.
____Loading package: tensorflow/tools/pip_package
ERROR: error loading package 'tensorflow/tools/pip_package': Encountered error while reading extension file 'cuda/build_defs.bzl': no such package '@local_config_cuda//cuda': Traceback (most recent call last):
	File "/tmp/nix-build-tensorflow-build-1.4.0-deps.drv-0/source/third_party/gpus/cuda_configure.bzl", line 1042
		_create_local_cuda_repository(repository_ctx)
	File "/tmp/nix-build-tensorflow-build-1.4.0-deps.drv-0/source/third_party/gpus/cuda_configure.bzl", line 905, in _create_local_cuda_repository
		_get_cuda_config(repository_ctx)
	File "/tmp/nix-build-tensorflow-build-1.4.0-deps.drv-0/source/third_party/gpus/cuda_configure.bzl", line 660, in _get_cuda_config
		_cuda_version(repository_ctx, cuda_toolkit_path, c...)
	File "/tmp/nix-build-tensorflow-build-1.4.0-deps.drv-0/source/third_party/gpus/cuda_configure.bzl", line 273, in _cuda_version
		auto_configure_fail(("Error running nvcc --version: ...))
	File "/tmp/nix-build-tensorflow-build-1.4.0-deps.drv-0/source/third_party/gpus/cuda_configure.bzl", line 129, in auto_configure_fail
		fail(("\n%sCuda Configuration Error:%...)))

Cuda Configuration Error: Error running nvcc --version: /nix/store/dmvacf0g2rma18a4wcq3f1a14sharwvf-cudatoolkit-8.0.61-unsplit/bin/nvcc: line 3: export: `/nix/store/3cv0q9g9zyg5alzzz6072rhdmvzhk5yy-cuda-floatn.h/include': not a valid identifier
/nix/store/dmvacf0g2rma18a4wcq3f1a14sharwvf-cudatoolkit-8.0.61-unsplit/bin/nvcc: line 3: export: `-isystem': not a valid identifier
/nix/store/dmvacf0g2rma18a4wcq3f1a14sharwvf-cudatoolkit-8.0.61-unsplit/bin/nvcc: line 3: export: `/nix/store/3cv0q9g9zyg5alzzz6072rhdmvzhk5yy-cuda-floatn.h/include': not a valid identifier
/nix/store/dmvacf0g2rma18a4wcq3f1a14sharwvf-cudatoolkit-8.0.61-unsplit/bin/nvcc: line 3: export: `-isystem': not a valid identifier
/nix/store/dmvacf0g2rma18a4wcq3f1a14sharwvf-cudatoolkit-8.0.61-unsplit/bin/nvcc: line 3: export: `/nix/store/166s7l3yjqfc8dj5hfqjb09dbfvp1850-python3-3.6.3/include': not a valid identifier
/nix/store/dmvacf0g2rma18a4wcq3f1a14sharwvf-cudatoolkit-8.0.61-unsplit/bin/nvcc: line 3: export: `-isystem': not a valid identifier
/nix/store/dmvacf0g2rma18a4wcq3f1a14sharwvf-cudatoolkit-8.0.61-unsplit/bin/nvcc: line 3: export: `/nix/store/xxkapzlxm7jfai8864npvdnkqrb7dqcj-jemalloc-4.5.0/include': not a valid identifier
/nix/store/dmvacf0g2rma18a4wcq3f1a14sharwvf-cudatoolkit-8.0.61-unsplit/bin/nvcc: line 3: export: `-isystem': not a valid identifier
/nix/store/dmvacf0g2rma18a4wcq3f1a14sharwvf-cudatoolkit-8.0.61-unsplit/bin/nvcc: line 3: export: `/nix/store/ky47lxj3wdzij8lc8hz5gx3sx04247yh-openmpi-1.10.7/include': not a valid identifier
/nix/store/dmvacf0g2rma18a4wcq3f1a14sharwvf-cudatoolkit-8.0.61-unsplit/bin/nvcc: line 3: export: `-isystem': not a valid identifier
/nix/store/dmvacf0g2rma18a4wcq3f1a14sharwvf-cudatoolkit-8.0.61-unsplit/bin/nvcc: line 3: export: `/nix/store/gpyaky34fdzbyvnj05lll4j2y9r6hrzz-cudatoolkit-8.0.61/include': not a valid identifier
/nix/store/dmvacf0g2rma18a4wcq3f1a14sharwvf-cudatoolkit-8.0.61-unsplit/bin/nvcc: line 3: export: `-isystem': not a valid identifier
/nix/store/dmvacf0g2rma18a4wcq3f1a14sharwvf-cudatoolkit-8.0.61-unsplit/bin/nvcc: line 3: export: `/nix/store/p179s2c1s96vgayzigyvnlscgihmsn27-cudatoolkit-8.0-cudnn-6.0/include': not a valid identifier

.
builder for ‘/nix/store/10zzbjkizj4966rg1xzm3k3fycrcfib9-tensorflow-build-1.4.0-deps.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/p6ca3y0mnyjwr4d4k4bp78xaqs4wxmah-tensorflow-build-1.4.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/awxj1rnxbffhfxmjn4yg6x8f1xjwnj6q-python3.6-tensorflow-1.4.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/16kdv1qcijp464rhh5x0ggb65fsy09wp-python3-3.6.3-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/16kdv1qcijp464rhh5x0ggb65fsy09wp-python3-3.6.3-env.drv’ failed
/usr/local/bin/nix-shell: failed to build all dependencies
```
