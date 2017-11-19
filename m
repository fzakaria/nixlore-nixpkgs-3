From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TensorFlow with CUDA broken as of c3255fe8
Date: Sun, 19 Nov 2017 15:12:27 +0000
Message-ID: <31828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31828
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to install tensorflowWithCuda fails with the message below. This is broken on latest nixpkgs master, and git bisect pointed me to c3255fe8ec326d2c8fe9462d49ed83aa64d3e68f as the offending commit.

```
____Loading package: tensorflow/tools/pip_package
____Loading package: @local_config_cuda//crosstool
____Loading package: @local_config_xcode//
____Loading package: @local_jdk//
____Loading package: @bazel_tools//tools/cpp
____Loading package: @local_config_cc//
____Loading complete.  Analyzing...
____Loading package: tensorflow/contrib/cluster_resolver
____Loading package: tensorflow/core
____Loading package: @nccl_archive//
____Loading package: tensorflow/python/saved_model
____Loading package: @gemmlowp//
____Loading package: @grpc//
ERROR: /tmp/nix-build-python3.5-tensorflow-1.3.1.drv-0/source/tensorflow/tools/pip_package/BUILD:100:1: no such package '@farmhash_archive//': BUILD file not found on package path and referenced by '//tensorflow/tools/pip_package:licenses'.
ERROR: Analysis of target '//tensorflow/tools/pip_package:build_pip_package' failed; build aborted.
____Elapsed time: 16.221s
builder for ‘/nix/store/aj3dnip64sinvm0pkgncjjjaklq4zlip-python3.5-tensorflow-1.3.1.drv’ failed with exit code 1
error: build of ‘/nix/store/aj3dnip64sinvm0pkgncjjjaklq4zlip-python3.5-tensorflow-1.3.1.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

### Steps to reproduce

Execute:

```
nix-shell -p pkgs.python35Packages.tensorflowWithCuda
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.56, NixOS, 17.09.2055.c19136c4c9 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2055.c19136c4c9, nixpkgs-17.09pre109651.6916f24e84"`
 - channels(hodapp): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31828
