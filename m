From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow: command line flags not recognized by Bazel 2.0
Date: Sun, 23 Feb 2020 06:30:54 +0000
Message-ID: <77771.c590032366@nixpkgs.nixlore.dev>
In-Reply-To: <77771@nixpkgs.nixlore.dev>
References: <77771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77771#issuecomment-590032366
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Officially the supported bazel versions for 1.15.2 are

```
_TF_MIN_BAZEL_VERSION = '0.24.1'
_TF_MAX_BAZEL_VERSION = '0.26.1'
```
Although bazel 1.2.1 seems to work. I'm getting failures on pulling the MKL dependencies on bazel 2, which is strange given I'm not enabling MKL during the build... 
```
ERROR: /build/output/external/mkl_dnn/BUILD.bazel:53:1: no such package '@mkl_dnn//third_party/mkl_dnn': BUILD file not found in directory 'third_party/mkl_dnn' of external repository @mkl_dnn. Add a BUILD file to a directory to mark it as a package. and referenced by '@mkl_dnn//:mkl_dnn'
Loading: 312 packages loaded
ERROR: /build/output/external/mkl_dnn/BUILD.bazel:53:1: no such package '@mkl_dnn//third_party/mkl_dnn': BUILD file not found in directory 'third_party/mkl_dnn' of external repository @mkl_dnn. Add a BUILD file to a directory to mark it as a package. and referenced by '@mkl_dnn//:mkl_dnn'
Loading: 312 packages loaded
ERROR: /build/output/external/mkl_dnn/BUILD.bazel:53:1: no such package '@mkl_dnn//third_party/mkl_dnn': BUILD file not found in directory 'third_party/mkl_dnn' of external repository @mkl_dnn. Add a BUILD file to a directory to mark it as a package. and referenced by '@mkl_dnn//:mkl_dnn'
Loading: 312 packages loaded
```
Maybe related? https://github.com/tensorflow/tensorflow/issues/36717

I have a branch (currently not working) where I've added back bazel 1 https://github.com/mjlbach/nixpkgs/tree/bazel_1
