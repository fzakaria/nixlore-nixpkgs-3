From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel-watcher is broken on Darwin
Date: Mon, 22 Jul 2019 13:53:48 +0000
Message-ID: <65268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65268
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`bazel-watcher` is not building on Darwin.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -A bazel-watcher`

**Expected behavior**
Bazel watcher correctly built.

**Additional context**

`bazel-watcher` was broken by 4dad0ae560708fee5d081c3f02bf94e4c6f4dfce. cc @guibou @Profpatsch @abbradar.

Build log
```console
unpacking sources
unpacking source archive /nix/store/6waa28r78jwaarcbwh14vd2i8lzgrnhl-source
source root is source
patching sources
applying patch /nix/store/jh9xn6gchwxn479l63aqrhgv3cr43n4n-use-go-in-path.patch
patching file WORKSPACE
applying patch /nix/store/c2nssk695bl2scdfvb0idrna2w12298k-686130f50cea274f7453f6abc8c5249654047462.patch
patching file WORKSPACE
applying patch /nix/store/fn6v9qklx9pbz974868pws1dhjkx7qfi-18bdb44832ccc533e0ab3923ef80060eeb24582d.patch
patching file WORKSPACE
configuring
no configure script, doing nothing
building
patching script interpreter paths in .
./release/release.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/d9wxsyxsj3ssjcbywwm35254d14yv87a-bash-4.4-p23/bin/bash"
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
Loading:
Loading: 0 packages loaded
Analyzing: target //ibazel:ibazel (1 packages loaded, 0 targets configured)
Analyzing: target //ibazel:ibazel (50 packages loaded, 6806 targets configured)
Analyzing: target //ibazel:ibazel (53 packages loaded, 7648 targets configured)
INFO: Analyzed target //ibazel:ibazel (53 packages loaded, 7784 targets configured).
INFO: Found 1 target...
[0 / 53] [Prepa] Writing file external/go_sdk/packages.txt [for host] ... (3 actions, 0 running)
INFO: From Executing genrule @net_zlib//:copy_public_headers [for host]:
/nix/store/9a77gahrjfv86qj3d396j1jm6ypvyhac-bash/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.ISO-8859-1): No such file or directory
INFO: From Executing genrule @com_google_protobuf//:_internal_wkt_protos_genrule:
/nix/store/9a77gahrjfv86qj3d396j1jm6ypvyhac-bash/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.ISO-8859-1): No such file or directory
[10 / 278] [Scann] Compiling external/net_zlib/uncompr.c [for host] ... (2 actions, 0 running)
ERROR: /private/var/folders/ck/ht80_l5d4c9_tnwmd5lqsxj40000gn/T/nix-build-bazel-watcher-0.10.3.drv-0/output/external/com_google_protobuf/BUILD:388:1: C++ compilation of rule '@com_google_protobuf//:protoc' failed (Exit 1) cc_wrapper.sh failed: error executing command external/local_config_cc/cc_wrapper.sh -U_FORTIFY_SOURCE -fstack-protector -Wall -Wthread-safety -Wself-assign -fcolor-diagnostics -fno-omit-frame-pointer -g0 -O2 '-D_FORTIFY_SOURCE=1' -DNDEBUG ... (remaining 38 argument(s) skipped)

Use --sandbox_debug to see verbose messages from the sandbox
/nix/store/9a77gahrjfv86qj3d396j1jm6ypvyhac-bash/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.ISO-8859-1): No such file or directory
/nix/store/d9wxsyxsj3ssjcbywwm35254d14yv87a-bash-4.4-p23/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.ISO-8859-1): No such file or directory
In file included from external/com_google_protobuf/src/google/protobuf/compiler/main.cc:33:
external/com_google_protobuf/src/google/protobuf/compiler/cpp/cpp_generator.h:40:10: fatal error: 'string' file not found
#include <string>
         ^~~~~~~~
1 error generated.
Target //ibazel:ibazel failed to build
Use --verbose_failures to see the command lines of failed build steps.
ERROR: /private/var/folders/ck/ht80_l5d4c9_tnwmd5lqsxj40000gn/T/nix-build-bazel-watcher-0.10.3.drv-0/source/ibazel/BUILD:17:1 C++ compilation of rule '@com_google_protobuf//:protoc' failed (Exit 1) cc_wrapper.sh failed: error executing command external/local_config_cc/cc_wrapper.sh -U_FORTIFY_SOURCE -fstack-protector -Wall -Wthread-safety -Wself-assign -fcolor-diagnostics -fno-omit-frame-pointer -g0 -O2 '-D_FORTIFY_SOURCE=1' -DNDEBUG ... (remaining 38 argument(s) skipped)

Use --sandbox_debug to see verbose messages from the sandbox
INFO: Elapsed time: 7.600s, Critical Path: 0.24s
INFO: 2 processes: 2 processwrapper-sandbox.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
builder for '/nix/store/cayv9fpjg09kr5i9mmriyd7nhdscn0dq-bazel-watcher-0.10.3.drv' failed with exit code 1
error: build of '/nix/store/cayv9fpjg09kr5i9mmriyd7nhdscn0dq-bazel-watcher-0.10.3.drv' failed
```
**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.6.0, macOS 10.14.5`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(yl): `"darwin, nixpkgs-19.09pre185256.5b8b5a694c7"`
 - nixpkgs: `/run/current-system/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: bazel-watcher
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65268
