From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tensorflow and Bazel 1.2.1 patches for glibc 2.3
Date: Mon, 24 Feb 2020 16:54:29 +0000
Message-ID: <80970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80970
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Tensorflow currently fails to build with bazel 2. It would be nice to keep a fixed version of bazel around for building the legacy tensorflow version (1.15.2) as TF 2 introduce API breaking changes.

In my attempts to package bazel 1, I've noticed that bazel 1 fails to build after commit https://github.com/NixOS/nixpkgs/commit/e80a85a0579ed226698d34f6388dc1cf9e7924bb, I wrote a bisect test to find this https://github.com/mjlbach/nix-bisect-bazel

Instead, bazel fails compiling GRPC 


```
ERROR: /build/bazel_src/third_party/grpc/BUILD:388:1: C++ compilation of rule '//third_party/grpc:gpr_base' failed (Exit 1)
[359 / 641] 7 actions running
    Compiling .../3.6.1/src/google/protobuf/descriptor.pb.cc; 6s local
    Compiling .../protobuf/3.6.1/src/google/protobuf/descriptor.cc; 6s local
    Compiling third_party/grpc/src/cpp/client/generic_stub.cc; 0s local
    //third_party/grpc:grpc_client_channel; 0s local
    //third_party/grpc:grpc_client_channel; 0s local
    //third_party/grpc:grpc_client_channel; 0s local
    Compiling third_party/grpc/src/core/lib/json/json.cc; 0s local
third_party/grpc/src/core/lib/gpr/log_linux.cc:43:13: error: ambiguating new declaration of 'long int gettid()'
   43 | static long gettid(void) { return syscall(__NR_gettid); }
      |             ^~~~~~
In file included from /nix/store/2v6pi2wj3lcsc3j48n7flx9mgqyii1lv-glibc-2.30-dev/include/unistd.h:1170,
                 from third_party/grpc/src/core/lib/gpr/log_linux.cc:41:
/nix/store/2v6pi2wj3lcsc3j48n7flx9mgqyii1lv-glibc-2.30-dev/include/bits/unistd_ext.h:34:16: note: old declaration '__pid_t gettid()'
   34 | extern __pid_t gettid (void) __THROW;
      |                ^~~~~~
third_party/grpc/src/core/lib/gpr/log_linux.cc:43:13: warning: 'long int gettid()' defined but not used [-Wunused-function]
   43 | static long gettid(void) { return syscall(__NR_gettid); }
      |             ^~~~~~
```

see here:
https://github.com/tensorflow/tensorflow/issues/33758
https://bugs.gentoo.org/701398
https://github.com/bazelbuild/bazel/commit/302acaa669236356df0af4f4be41bac357569439


**To Reproduce**
Steps to reproduce the behavior:
1. Clone the above repo
2. Set NIXPKGS to point at a local nixpkgs instance
3. Run run_bisect.sh

**Expected behavior**
Bazel 1 builds

### I will likely need to submit 3 PRs:

- [x]  Add a separate bazel derivation for 1.2.1 including the glibc patch
- [x]  Allow bazelBuild to select between 1 and 2 (2 being the default)
- [x]  Update the tensorflow derivation with the glibc patches

This was my first attempt at a bazel 1 selectable derivation  https://github.com/mjlbach/nixpkgs/tree/bazel_1.

I made this branch with patches applied to tensorflow and bazel:
https://github.com/mjlbach/nixpkgs/tree/tensorflow_1_compat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80970
