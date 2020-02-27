From: "ivantomac" <ivantomac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.tensorflow fails to build
Date: Thu, 27 Feb 2020 23:43:46 +0000
Message-ID: <81221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81221
X-GitHub-Login: ivantomac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Tensorflow build fails with the following error message:

```
ERROR: /build/output/external/grpc/BUILD:507:1: C++ compilation of rule '@grpc//:gpr_base' failed (Exit 1)
[150 / 5,379] 15 actions running
    @com_google_protobuf//:protobuf_lite; 1s local
    Compiling external/mkl_dnn/src/cpu/gemm_x8s8s32x_convolution.cpp; 1s local
    @com_google_protobuf//:protobuf_lite; 1s local
    @com_google_protobuf//:protobuf_lite; 1s local
    @mkl_dnn//:mkldnn_single_threaded; 0s local
    @com_google_protobuf//:protobuf_lite; 0s local
    @com_google_protobuf//:protobuf_lite; 0s local
    @com_google_protobuf//:protobuf_lite; 0s local ...
external/grpc/src/core/lib/gpr/log_linux.cc:43:13: error: ambiguating new declaration of 'long int gettid()'
   43 | static long gettid(void) { return syscall(__NR_gettid); }
      |             ^~~~~~
In file included from /nix/store/6gv97caz9j97bgq4kb7wjxs75znzd6bb-glibc-2.30-dev/include/unistd.h:1170,
                 from external/grpc/src/core/lib/gpr/log_linux.cc:41:
/nix/store/6gv97caz9j97bgq4kb7wjxs75znzd6bb-glibc-2.30-dev/include/bits/unistd_ext.h:34:16: note: old declaration '__pid_t gettid()'
   34 | extern __pid_t gettid (void) __THROW;
      |                ^~~~~~
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install python3Packages.tensorflow.

**Expected behavior**
Tensorflow should install without errors.

**Additional context**
I have Tensorflow installed under `system.extraDependencies`.

**Metadata**
Results of `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.6, NixOS, 20.09pre214772.55beed9922c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre214772.55beed9922c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- python3Packages.tensorflow
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81221
