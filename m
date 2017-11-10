From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow build fails on master
Date: Fri, 10 Nov 2017 18:55:52 +0000
Message-ID: <31492.c343556660@nixpkgs.nixlore.dev>
In-Reply-To: <31492@nixpkgs.nixlore.dev>
References: <31492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31492#issuecomment-343556660
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately not:

```
$ nix run nixpkgs.pythonPackages.tensorflow --sandbox
builder for '/nix/store/ikrfvs0blbi9ibvw7y1s0nkv3l7ikbcr-python2.7-tensorflow-1.3.1.drv' failed with exit code 1; last 10 log lines:
  ____Loading package: tensorflow/contrib/boosted_trees
  ____Loading package: tensorflow/contrib/cluster_resolver
  ____Loading package: tensorflow/python/saved_model
  ____Loading package: tensorflow/contrib/signal
  ____Loading package: tensorflow/core
  ____Loading package: @protobuf//
  ____Loading package: third_party/hadoop
  ERROR: /tmp/nix-build-python2.7-tensorflow-1.3.1.drv-0/source/tensorflow/tools/pip_package/BUILD:100:1: no such package '@lmdb//': BUILD file not found on package path and referenced by '//tensorflow/tools/pip_package:licenses'.
  ERROR: Analysis of target '//tensorflow/tools/pip_package:build_pip_package' failed; build aborted.
  ____Elapsed time: 4.051s
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/ikrfvs0blbi9ibvw7y1s0nkv3l7ikbcr-python2.7-tensorflow-1.3.1.drv' failed
```
