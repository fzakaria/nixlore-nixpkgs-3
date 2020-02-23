From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.2.1 -> 2.0.0
Date: Sun, 23 Feb 2020 23:19:41 +0000
Message-ID: <76851.c590128724@nixpkgs.nixlore.dev>
In-Reply-To: <76851@nixpkgs.nixlore.dev>
References: <76851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76851#issuecomment-590128724
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm willing to do the work, but I'm having trouble building bazel when I cherry pick 4fdea7312e8cfe13306cd8d70ee6b060dae956e3 into master.

```
[42 / 1,642] 8 actions running
//src/main/java/com/google/devtools/build/lib:bazel/BazelServer; 0s local 
Action .../google/devtools/build/lib/runtime/commands/LICENSE; 0s local 
Compiling external/bazel_tools/.../zlib/zutil.c [for host]; 0s local
Compiling external/bazel_tools/.../ijar/zip_main.cc [for host]; 0s local
@com_google_protobuf//:protoc_lib; 0s local 
Compiling third_party/grpc/src/core/lib/gpr/log_linux.cc; 0s local  
@com_google_protobuf//:protoc_lib; 0s local
@com_google_protobuf//:protoc_lib; 0s local 
ERROR: /build/bazel_src/third_party/grpc/BUILD:388:1: C++ compilation of rule '//third_party/grpc:gpr_base' failed (Exit 1) 
[44 / 1,642] 7 actions running
//src/main/java/com/google/devtools/build/lib:bazel/BazelServer; 0s local 
Action .../google/devtools/build/lib/runtime/commands/LICENSE; 0s local  
Compiling external/bazel_tools/.../ijar/zip_main.cc [for host]; 0s local
@com_google_protobuf//:protoc_lib; 0s local 
@com_google_protobuf//:protoc_lib; 0s local 
@com_google_protobuf//:protoc_lib; 0s local
 JavacBootstrap .../lib/shell/libshell-skylark.jar [for host]; 0s local third_party/grpc/src/core/lib/gpr/log_linux.cc:43:13: error: ambiguating new declaration of 'long int gettid()'    43 | static long gettid(void) { return syscall(__NR_gettid); }       |             ^~~~~~ In file included from /nix/store/6gv97caz9j97bgq4kb7wjxs75znzd6bb-glibc-2.30-dev/include/unistd.h:1170,                  from third_party/grpc/src/core/lib/gpr/log_linux.cc:41: /nix/store/6gv97caz9j97bgq4kb7wjxs75znzd6bb-glibc-2.30-dev/include/bits/unistd_ext.h:34:16: note: old declaration '__pid_t gettid()'    34 | extern __pid_t gettid (void) __THROW;       |                ^~~~~~ third_party/grpc/src/core/lib/gpr/log_linux.cc:43:13: warning: 'long int gettid()' defined but not used [-Wunused-function]    43 | static long gettid(void) { return syscall(__NR_gettid); }       |             ^~~~~~ [44 / 1,642] 7 actions running     //src/main/java/com/google/devtools/build/lib:bazel/BazelServer; 0s local     Action .../google/devtools/build/lib/runtime/commands/LICENSE; 0s local     Compiling external/bazel_tools/.../ijar/zip_main.cc [for host]; 0s local     @com_google_protobuf//:protoc_lib; 0s local     @com_google_protobuf//:protoc_lib; 0s local     @com_google_protobuf//:protoc_lib; 0s local     JavacBootstrap .../lib/shell/libshell-skylark.jar [for host]; 0s local Target //src:bazel_nojdk failed to build 
[51 / 1,642] checking cached actions INFO: Elapsed time: 5.687s, Critical Path: 0.22s
[51 / 1,642] checking cached actions INFO: 1 process: 1 local.
[51 / 1,642] checking cached actions 

FAILED: Build did NOT complete successfully FAILED: Build did NOT complete successfully
ERROR: Could not build Bazel builder for '/nix/store/bippk1116v8gaf7085bb9m9z4v367fj5-bazel-1.2.1.drv' failed with exit code 1 error: build of '/nix/store/bippk1116v8gaf7085bb9m9z4v367fj5-bazel-1.2.1.drv' failed
```

Here's my very sloppy prototype branch for adding a bazel 1 https://github.com/mjlbach/nixpkgs/tree/bazel_1
