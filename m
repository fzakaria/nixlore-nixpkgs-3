From: "mrkgnao" <mrkgnao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TensorFlow cannot be built
Date: Sun, 17 Dec 2017 16:56:10 +0000
Message-ID: <32766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32766
X-GitHub-Login: mrkgnao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I can't build TensorFlow (with or without CUDA support) from `nixpkgs` master. I want to use a `cudaSupport = true` override, but removing that makes no difference.

I'm using a local checkout of Nixpkgs master (`4fb4d2f407878b0e49161df001e022ea52307ab3`), because I want to enable SSE/AVX usage if possible (which I think was added in a recent commit).

Here are the relevant lines from the log:

```
ERROR: /tmp/nix-build-python3.6-tensorflow-1.3.1.drv-0/source/tensorflow/tools/pip_package/BUILD:100:1: no such package '@zlib_archive//': BUILD file not found on package path and referenced by '//tensorflow/tools/pip_package:licenses'.
ERROR: Analysis of target '//tensorflow/tools/pip_package:build_pip_package' failed; build aborted.
```

The "no such package" is different each time: rerunning gives me

```
ERROR: /tmp/nix-build-python3.6-tensorflow-1.3.1.drv-0/source/tensorflow/tools/pip_package/BUILD:100:1: no such package '@org_python_pypi_backports_weakref//': BUILD file not found on package path and referenced by '//tensorflow/tools/pip_package:licenses'.
ERROR: Analysis of target '//tensorflow/tools/pip_package:build_pip_package' failed; build aborted.
```

instead, for example.

### Steps to reproduce

This is my `shell.nix`:

```nix
with import /home/frob/repos/nixpkgs {};

(let
  python = let
    packageOverrides = self: super: {
      tensorflow = super.tensorflow.override {
        cudaSupport = true; # removing this doesn't change the outcome

        #sse42Support = true;
        #avx2Support = true;
        #fmaSupport = true;
      };
    };
  in pkgs.python3.override {inherit packageOverrides;};

in python.withPackages(ps: [ps.tensorflow])).env
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 17.09.2281.b4a0c011e81 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(frob): `"unstable-18.03pre122433.8a7b2f889dd"`
 - channels(root): `"nixos-17.09.2281.b4a0c011e81"`
 - channels(mrkgnao): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

## Log

```
./output/external/pcre/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/pcre/test-driver: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/pcre/depcomp: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/pcre/RunTest: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/pcre/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/pcre/ar-lib: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/pcre/compile: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/pcre/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/pcre/RunGrepTest: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/gemmlowp/meta/generators/metagemm_generate_headers.sh: interpreter directive changed from "/bin/bash" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/bash"
./output/external/gemmlowp/scripts/test-android.sh: interpreter directive changed from "/bin/bash" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/bash"
./output/external/cub_archive/experimental/spmv_script.sh: interpreter directive changed from "/bin/bash" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/bash"
./output/external/gif_archive/missing: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/gif_archive/configure: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/gif_archive/install-sh: interpreter directive changed from "/bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/gif_archive/test-driver: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/gif_archive/autogen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/gif_archive/depcomp: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/gif_archive/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/gif_archive/ar-lib: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/gif_archive/compile: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./output/external/gif_archive/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/sh"
./tools/tf_env_collect.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/sxwh6a4v8xdlvg4jf3vl2jh9l5760hsc-bash-4.4-p12/bin/bash"
..........
____Loading package: tensorflow/tools/pip_package
____Loading package: @local_config_cuda//crosstool
____Loading package: @local_config_xcode//
____Loading package: @bazel_tools//tools/cpp
____Loading package: @local_config_cc//
____Loading complete.  Analyzing...
____Loading package: tensorflow
____Loading package: tensorflow/contrib/labeled_tensor
____Loading package: @bazel_tools//tools/python
____Loading package: tensorflow/contrib/tpu
____Loading package: @nccl_archive//
ERROR: /tmp/nix-build-python3.6-tensorflow-1.3.1.drv-0/source/tensorflow/tools/pip_package/BUILD:100:1: no such package '@zlib_archive//': BUILD file not found on package path and referenced by '//tensorflow/tools/pip_package:licenses'.
ERROR: Analysis of target '//tensorflow/tools/pip_package:build_pip_package' failed; build aborted.
____Elapsed time: 17.325s
builder for ‘/nix/store/hm15yx9635c498f6cviibixnxn35m0wf-python3.6-tensorflow-1.3.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/chd3p45s06m4xlfk9h02shkkp9zf2pl7-python3-3.6.3-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/chd3p45s06m4xlfk9h02shkkp9zf2pl7-python3-3.6.3-env.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32766
