From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tensorflow build fails on master
Date: Fri, 10 Nov 2017 17:57:47 +0000
Message-ID: <31492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31492
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On 18.03-Impala the package `pythonPackages.tensorflow` fails to build when using `pythonPackages`, `python3Packages` or `python36Packages` (didn't work on my machine and the machine of @fpletz)

The error message looks like this:

```
$ nix-build -A pythonPackages.tensorflow
...
____Loading package: tensorflow/tools/pip_package
____Loading package: @bazel_tools//tools/cpp
____Loading package: @bazel_tools//tools/jdk
____Loading package: @local_config_xcode//
____Loading package: @local_jdk//
____Loading package: @local_config_cc//
____Loading complete.  Analyzing...
____Loading package: tensorflow/python/tools
____Loading package: @nccl_archive//
____Loading package: tensorflow/python
ERROR: /tmp/nix-build-python2.7-tensorflow-1.3.1.drv-0/source/tensorflow/tools/pip_package/BUILD:100:1: no such package '@zlib_archive//': BUILD file not found on package path and referenced by '//tensorflow/tools/pip_package:licenses'.
ERROR: Analysis of target '//tensorflow/tools/pip_package:build_pip_package' failed; build aborted.
____Elapsed time: 4.076s
builder for '/nix/store/1chcdjqqnljpwd8xznwf7pql02s2h38x-python2.7-tensorflow-1.3.1.drv' failed with exit code 1
error: build of '/nix/store/1chcdjqqnljpwd8xznwf7pql02s2h38x-python2.7-tensorflow-1.3.1.drv' failed
``` 

```
$ nix-build -A python3Packages.tensorflow
...
____Loading package: tensorflow/tools/pip_package
____Loading package: @bazel_tools//tools/cpp
____Loading package: @bazel_tools//tools/jdk
____Loading package: @local_config_xcode//
____Loading package: @local_jdk//
____Loading package: @local_config_cc//
____Loading complete.  Analyzing...
____Loading package: tensorflow/contrib/slim
____Loading package: tensorflow/python
____Loading package: tensorflow/contrib/tensor_forest
____Loading package: @grpc//
____Loading package: tensorflow/contrib/timeseries
ERROR: /tmp/nix-build-python3.6-tensorflow-1.3.1.drv-0/source/tensorflow/tools/pip_package/BUILD:100:1: no such package '@png_archive//': BUILD file not found on package path and referenced by '//tensorflow/tools/pip_package:licenses'.
ERROR: Analysis of target '//tensorflow/tools/pip_package:build_pip_package' failed; build aborted.
____Elapsed time: 4.044s
builder for '/nix/store/2hqd8afh58mvr72301apqh5yv6x57bql-python3.6-tensorflow-1.3.1.drv' failed with exit code 1
error: build of '/nix/store/2hqd8afh58mvr72301apqh5yv6x57bql-python3.6-tensorflow-1.3.1.drv' failed
```

The first commit which affects tensorflow and is not incorporated in 17.09 is https://github.com/NixOS/nixpkgs/commit/1f2a18d9163f75c1001a04157f195557b0c24f8a#diff-4c48ecaa454daa000c372b8b2ca7cfbe by @abbradar.
However this might be a transitive issue caused by Bazel.

### Steps to reproduce

run `nix-build -A pythonPackages.tensorflow` or `nix-build -A python3Packages.tensorflow` on master.

When pinning NixOS to 17.09 it works perfectly fine.

## Technical details

* System: 18.03pre119245.5cfd049a03 (Impala) / https://github.com/Ma27/nixpkgs/commit/0a97b9de7bc7a337aa81ad49203eafc092bd1873
* Nix version: 1.12pre5663_c7af84ce
* Nixpkgs version: see System versions
* Sandboxing enabled: currently not

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31492
