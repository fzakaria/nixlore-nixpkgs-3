From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow build fails on master
Date: Wed, 01 Aug 2018 02:25:18 +0000
Message-ID: <31492.c409428180@nixpkgs.nixlore.dev>
In-Reply-To: <31492@nixpkgs.nixlore.dev>
References: <31492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31492#issuecomment-409428180
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar isn't the hydra server building `bin.nix` and not the `default.nix`?  Or, at least, on `master` in `python-packages.nix` it says
```
  tensorflow =
    if stdenv.isDarwin
    then callPackage ../development/python-modules/tensorflow/bin.nix { }
    else callPackage ../development/python-modules/tensorflow/bin.nix rec {
      ...
    };
```

If I change this to use `bazel` based `default.nix` file I get
```
nix-build -A pythonPackages.tensorflow
```
```
...
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
........
Loading:
Loading: 0 packages loaded
Analyzing: target //tensorflow/tools/pip_package:build_pip_package (2 packages loaded)
Analyzing: target //tensorflow/tools/pip_package:build_pip_package (65 packages loaded)
Analyzing: target //tensorflow/tools/pip_package:build_pip_package (115 packages loaded)
ERROR: /build/output/external/jpeg/BUILD:122:12: Illegal ambiguous match on configurable attribute "deps" in @jpeg//:jpeg:
@jpeg//:k8
@jpeg//:armeabi-v7a
Multiple matches are not allowed unless one is unambiguously more specialized.
ERROR: Analysis of target '//tensorflow/tools/pip_package:build_pip_package' failed; build aborted:

/build/output/external/jpeg/BUILD:122:12: Illegal ambiguous match on configurable attribute "deps" in @jpeg//:jpeg:
@jpeg//:k8
@jpeg//:armeabi-v7a
Multiple matches are not allowed unless one is unambiguously more specialized.
INFO: Elapsed time: 4.480s
INFO: 0 processes.
FAILED: Build did NOT complete successfully (124 packages loaded)
FAILED: Build did NOT complete successfully (124 packages loaded)
builder for '/nix/store/lq5lr44hp3c61qbfafllwvin93zsx7p4-tensorflow-build-1.5.0.drv' failed with exit code 1
cannot build derivation '/nix/store/lfazj9kahmpgqmbp8ncgxd0647f1ckvn-python2.7-tensorflow-1.5.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lfazj9kahmpgqmbp8ncgxd0647f1ckvn-python2.7-tensorflow-1.5.0.drv' failed
```
