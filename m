From: "mfarrugi" <mfarrugi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel-0.7.0 is broken
Date: Sat, 04 Nov 2017 14:48:17 +0000
Message-ID: <31249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31249
X-GitHub-Login: mfarrugi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Bazel looks for `/nix/store/anrav5mpp5vkn6i8igs525acab92qy5h-bash/bin/bash` but it is missing from `/nix/store`.

It looks like [`customBash`](https://github.com/NixOS/nixpkgs/blob/ac2976d829b071e17e77383beddd3cb7f7566513/pkgs/development/tools/build-managers/bazel/default.nix#L26) is what's missing.

```
>> bazel build @examples//hello_world --verbose_failures

INFO: Analysed target @examples//hello_world:hello_world (0 packages loaded).
INFO: Found 1 target...
ERROR: /home/marco/.cache/bazel/_bazel_marco/3a9f39bc0e5391c2faab6d2cc622a795/external/examples/hello_lib/BUILD:11:1: error executing shell command: 'set -e; rm -rf bazel-out/local-fastbuild/bin/external/examples/hello_lib/hello_lib.deps; mkdir bazel-out/local-fastbuild/bin/external/examples/hello_lib/hello_lib.deps
 LD_LIBRARY_PATH=external/rus...' failed (Exit 1): bash failed: error executing command 
  (cd /home/marco/.cache/bazel/_bazel_marco/3a9f39bc0e5391c2faab6d2cc622a795/execroot/io_bazel_rules_rust && \
  exec env - \
    PATH=/nix/store/046pkfmbvjnj0z69m6zhhykbnnjhbm9d-gcc-wrapper-6.4.0/bin:/nix/store/62xhdn2amwp4px9fga70i6qc0s9zjiy3-openjdk-8u152b16/bin:/home/marco/.nix-profile/bin:/home/marco/.nix-profile/sbin:/home/marco/bin:/u/marco/bin:/u/marco/bin/share:/usr/local/bin:/usr/local/sbin:/usr/local/ant/bin:/usr/X11R6/bin:/bin:/sbin:/usr/bin:/usr/sbin:/usr/pkg/bin:/usr/pkg/sbin:/home/marco/.cargo/bin \
  /nix/store/anrav5mpp5vkn6i8igs525acab92qy5h-bash/bin/bash -c 'set -e; rm -rf bazel-out/local-fastbuild/bin/external/examples/hello_lib/hello_lib.deps; mkdir bazel-out/local-fastbuild/bin/external/examples/hello_lib/hello_lib.deps
 LD_LIBRARY_PATH=external/rust_linux_x86_64/rustc/lib DYLD_LIBRARY_PATH=external/rust_linux_x86_64/rustc/lib external/rust_linux_x86_64/rustc/bin/rustc external/examples/hello_lib/src/lib.rs --crate-name hello_lib --crate-type lib -C opt-level=3 --codegen ar=/usr/bin/ar --codegen linker=/nix/store/046pkfmbvjnj0z69m6zhhykbnnjhbm9d-gcc-wrapper-6.4.0/bin/gcc --codegen link-args='\'''\'' -L all=external/rust_linux_x86_64/rust-std-x86_64-unknown-linux-gnu/lib/rustlib/x86_64-unknown-linux-gnu/lib --out-dir bazel-out/local-fastbuild/bin/external/examples/hello_lib --emit=dep-info,link')

Use --sandbox_debug to see verbose messages from the sandbox
src/main/tools/linux-sandbox-pid1.cc:421: "execvp(/nix/store/anrav5mpp5vkn6i8igs525acab92qy5h-bash/bin/bash, 0x2167de0)": No such file or directory
Target @examples//hello_world:hello_world failed to build
INFO: Elapsed time: 0.245s, Critical Path: 0.06s
FAILED: Build did NOT complete successfully

```



### Steps to reproduce
```
nix-env -i bazel
git clone https://github.com/bazelbuild/rules_rust
cd rules_rust
bazel build @examples//hello_world --verbose_failures
```

```
nix-env -i bazel
git clone https://github.com/bazelbuild/bazel
cd bazel
bazel build //examples/java-skylark/... --verbose_failures
```

## Technical details

* System: `Linux sedentary 4.8.0-32-generic #34~16.04.1-Ubuntu SMP Tue Dec 13 17:03:41 UTC 2016 x86_64 x86_64 x86_64 GNU/Linux`

* Nix version: `nix-env (Nix) 1.11.15`
* Nixpkgs version: `"18.03pre119245.5cfd049a03"`
* Sandboxing enabled: `grep: /etc/nix/nix.conf: No such file or directory`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31249
