From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel fails to build java-tutorial project
Date: Wed, 02 Oct 2019 03:05:46 +0000
Message-ID: <70219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70219
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I tried running through the [Bazel Java Tutorial](https://docs.bazel.build/versions/master/tutorial/java.html), but the first `bazel build` command in it fails.

**To Reproduce**
```
$ rm -rf ~/.cache/bazel/

$ nix-shell --pure -p git -p cacert -p bazel -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/568a19b24e1720d58b9bc5644b724faf042079ef.tar.gz                         

[nix-shell:~/git/bazel]$ git clone https://github.com/bazelbuild/examples/                                           
Cloning into 'examples'...
remote: Enumerating objects: 28, done.
remote: Counting objects: 100% (28/28), done.
remote: Compressing objects: 100% (22/22), done.
remote: Total 1038 (delta 10), reused 11 (delta 4), pack-reused 1010
Receiving objects: 100% (1038/1038), 341.04 KiB | 3.31 MiB/s, done.
Resolving deltas: 100% (355/355), done.

[nix-shell:~/git/bazel]$ cd examples/java-tutorial/

[nix-shell:~/git/bazel/examples/java-tutorial]$ git rev-parse HEAD
b901a7c7dcb46377b8e72f73e6c9d1a81c009424

[nix-shell:~/git/bazel/examples/java-tutorial]$ bazel build --toolchain_resolution_debug --sandbox_debug --verbose_failures //:ProjectRunner
Extracting Bazel installation...
Starting local Bazel server and connecting to it...
INFO: ToolchainResolution: Looking for toolchain of type @bazel_tools//tools/cpp:toolchain_type...
INFO: ToolchainResolution:   Considering toolchain @local_config_cc//:cc-compiler-armabi-v7a...
INFO: ToolchainResolution:     Toolchain constraint @platforms//cpu:cpu has value @platforms//cpu:arm, which does not match value @platforms//cpu:x86_64 from the target platform @bazel_tools//platforms:target_platform
INFO: ToolchainResolution:     Toolchain constraint @platforms//os:os has value @platforms//os:android, which does not match value @platforms//os:linux from the target platform @bazel_tools//platforms:target_platform
INFO: ToolchainResolution:   Rejected toolchain @local_config_cc//:cc-compiler-armabi-v7a, because of target platform mismatch
INFO: ToolchainResolution:   Considering toolchain @local_config_cc//:cc-compiler-k8...
INFO: ToolchainResolution:   For toolchain type @bazel_tools//tools/cpp:toolchain_type, possible execution platforms and toolchains: {@bazel_tools//platforms:host_platform -> @local_config_cc//:cc-compiler-k8}
INFO: ToolchainResolution: Selected execution platform @bazel_tools//platforms:host_platform, type @bazel_tools//tools/cpp:toolchain_type -> toolchain @local_config_cc//:cc-compiler-k8
INFO: ToolchainResolution: Selected execution platform @bazel_tools//platforms:host_platform, 
INFO: ToolchainResolution: Selected execution platform @bazel_tools//platforms:host_platform, 
INFO: ToolchainResolution: Looking for toolchain of type @bazel_tools//tools/cpp:toolchain_type...
INFO: ToolchainResolution:   Considering toolchain @local_config_cc//:cc-compiler-armabi-v7a...
INFO: ToolchainResolution:     Toolchain constraint @platforms//cpu:cpu has value @platforms//cpu:arm, which does not match value @platforms//cpu:x86_64 from the target platform @bazel_tools//platforms:target_platform
INFO: ToolchainResolution:     Toolchain constraint @platforms//os:os has value @platforms//os:android, which does not match value @platforms//os:linux from the target platform @bazel_tools//platforms:target_platform
INFO: ToolchainResolution:   Rejected toolchain @local_config_cc//:cc-compiler-armabi-v7a, because of target platform mismatch
INFO: ToolchainResolution:   Considering toolchain @local_config_cc//:cc-compiler-k8...
INFO: ToolchainResolution:   For toolchain type @bazel_tools//tools/cpp:toolchain_type, possible execution platforms and toolchains: {@bazel_tools//platforms:host_platform -> @local_config_cc//:cc-compiler-k8}
INFO: ToolchainResolution: Selected execution platform @bazel_tools//platforms:host_platform, type @bazel_tools//tools/cpp:toolchain_type -> toolchain @local_config_cc//:cc-compiler-k8
INFO: ToolchainResolution: Looking for toolchain of type @bazel_tools//tools/jdk:runtime_toolchain_type...
INFO: ToolchainResolution:   Considering toolchain @bazel_tools//tools/jdk:dummy_java_runtime...
INFO: ToolchainResolution:   For toolchain type @bazel_tools//tools/jdk:runtime_toolchain_type, possible execution platforms and toolchains: {@bazel_tools//platforms:host_platform -> @bazel_tools//tools/jdk:dummy_java_runtime}
INFO: ToolchainResolution: Selected execution platform @bazel_tools//platforms:host_platform, type @bazel_tools//tools/jdk:runtime_toolchain_type -> toolchain @bazel_tools//tools/jdk:dummy_java_runtime
INFO: ToolchainResolution: Looking for toolchain of type @bazel_tools//tools/jdk:toolchain_type...
INFO: ToolchainResolution:   Considering toolchain @bazel_tools//tools/jdk:dummy_toolchain...
INFO: ToolchainResolution:   For toolchain type @bazel_tools//tools/jdk:toolchain_type, possible execution platforms and toolchains: {@bazel_tools//platforms:host_platform -> @bazel_tools//tools/jdk:dummy_toolchain}
INFO: ToolchainResolution: Selected execution platform @bazel_tools//platforms:host_platform, type @bazel_tools//tools/jdk:toolchain_type -> toolchain @bazel_tools//tools/jdk:dummy_toolchain
INFO: ToolchainResolution: Looking for toolchain of type @bazel_tools//tools/jdk:runtime_toolchain_type...
INFO: ToolchainResolution:   Considering toolchain @bazel_tools//tools/jdk:dummy_java_runtime...
INFO: ToolchainResolution:   For toolchain type @bazel_tools//tools/jdk:runtime_toolchain_type, possible execution platforms and toolchains: {@bazel_tools//platforms:host_platform -> @bazel_tools//tools/jdk:dummy_java_runtime}
INFO: ToolchainResolution: Selected execution platform @bazel_tools//platforms:host_platform, type @bazel_tools//tools/jdk:runtime_toolchain_type -> toolchain @bazel_tools//tools/jdk:dummy_java_runtime
INFO: Analyzed target //:ProjectRunner (18 packages loaded, 253 targets configured).
INFO: Found 1 target...
ERROR: /home/matt/.cache/bazel/_bazel_matt/6717a9ca6c91b98f526134ba167e1b4c/external/bazel_tools/tools/jdk/BUILD:318:1: Action external/bazel_tools/tools/jdk/platformclasspath_classes/DumpPlatformClassPath.class failed (Exit 1) linux-sandbox failed: error executing command 
  (cd /home/matt/.cache/bazel/_bazel_matt/6717a9ca6c91b98f526134ba167e1b4c/sandbox/linux-sandbox/1/execroot/__main__ && \
  exec env - \
    TMPDIR=/run/user/1000 \
  /home/matt/.cache/bazel/_bazel_matt/install/b8e944d057e0dd8fd87d820b40e08c4c/_embedded_binaries/linux-sandbox -t 15 -w /home/matt/.cache/bazel/_bazel_matt/6717a9ca6c91b98f526134ba167e1b4c/sandbox/linux-sandbox/1/execroot/__main__ -w /run/user/1000 -w /dev/shm -w /tmp -D -- external/remotejdk11_linux/bin/javac -source 8 -target 8 -Xlint:-options -cp external/remotejdk11_linux/lib/tools.jar -d bazel-out/k8-fastbuild/bin/external/bazel_tools/tools/jdk/platformclasspath_classes external/bazel_tools/tools/jdk/DumpPlatformClassPath.java)
src/main/tools/linux-sandbox.cc:154: linux-sandbox-pid1 has PID 24123
src/main/tools/linux-sandbox-pid1.cc:175: working dir: /home/matt/.cache/bazel/_bazel_matt/6717a9ca6c91b98f526134ba167e1b4c/sandbox/linux-sandbox/1/execroot/__main__
src/main/tools/linux-sandbox-pid1.cc:194: writable: /home/matt/.cache/bazel/_bazel_matt/6717a9ca6c91b98f526134ba167e1b4c/sandbox/linux-sandbox/1/execroot/__main__
src/main/tools/linux-sandbox-pid1.cc:194: writable: /run/user/1000
src/main/tools/linux-sandbox-pid1.cc:194: writable: /dev/shm
src/main/tools/linux-sandbox-pid1.cc:194: writable: /tmp
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /proc
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/kernel/security
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup/unified
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup/systemd
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup/cpuset
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup/rdma
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup/memory
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup/net_cls,net_prio
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup/freezer
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup/pids
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup/cpu,cpuacct
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup/devices
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup/hugetlb
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup/blkio
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/cgroup/perf_event
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/fs/bpf
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /sys/kernel/debug
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /dev
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /dev/pts
src/main/tools/linux-sandbox-pid1.cc:265: remount rw: /dev/shm
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /dev/mqueue
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /dev/hugepages
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /run
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /run/keys
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /run/wrappers
src/main/tools/linux-sandbox-pid1.cc:265: remount rw: /run/user/1000
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /nix/store
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /gentoo
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /gentoo/boot
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /gentoo/usr
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /gentoo/usr/portage/distfiles
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /gentoo/opt
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /gentoo/home
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /gentoo/tmp
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /gentoo/var
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /gentoo/var/backups/phone
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /gentoo/nix
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /home
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /home/matt/.bitcoin-toplevel
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /home/matt/.bitcoin
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /home/matt/music
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /home/matt/camera
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /home/matt/camera/capture-2015
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /home/matt/camera/capture-2010
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /home/matt/camera/capture-2013
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /home/matt/camera/generated-website
src/main/tools/linux-sandbox-pid1.cc:265: remount ro: /var/lib/crashplan/cache
src/main/tools/linux-sandbox-pid1.cc:265: remount rw: /home/matt/.cache/bazel/_bazel_matt/6717a9ca6c91b98f526134ba167e1b4c/sandbox/linux-sandbox/1/execroot/__main__
src/main/tools/linux-sandbox-pid1.cc:265: remount rw: /home/matt/.cache/bazel/_bazel_matt/6717a9ca6c91b98f526134ba167e1b4c/sandbox/linux-sandbox/1/execroot/__main__
src/main/tools/linux-sandbox-pid1.cc:265: remount rw: /run/user/1000
src/main/tools/linux-sandbox-pid1.cc:265: remount rw: /dev/shm
src/main/tools/linux-sandbox-pid1.cc:265: remount rw: /tmp
src/main/tools/process-tools.cc:118: sigaction(32, &sa, nullptr) failed
src/main/tools/process-tools.cc:118: sigaction(33, &sa, nullptr) failed
src/main/tools/linux-sandbox-pid1.cc:427: "execvp(external/remotejdk11_linux/bin/javac, 0x15f99f0)": No such file or directory
src/main/tools/linux-sandbox-pid1.cc:437: waitpid returned 2
src/main/tools/linux-sandbox-pid1.cc:457: child exited with code 1
src/main/tools/linux-sandbox.cc:204: child exited normally with exitcode 1
Target //:ProjectRunner failed to build
INFO: Elapsed time: 74.900s, Critical Path: 0.08s
INFO: 0 processes.
FAILED: Build did NOT complete successfully
```

**Expected behavior**
Commands in the tutorial should succeed as expected.

**Additional context**
The line `Fetching https://mirror.bazel.build/openjdk/azul-zulu11.2.3-jdk11.0.1/zulu11.2.3-jdk11.0.1-linux_x64.tar.gz; 6,086,624b` appears while the build is running, but is not present in the final output.  This is surprising since it seems like there is some special handling for pre-fetching and patching Java in `pkgs/development/tools/build-managers/bazel/default.nix`.  But I'm just learning about Bazel, so maybe I'm missing something!  :)

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.74, NixOS, 20.03.git.568a19b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-16.03.1299.a8e0739"`
 - nixpkgs: `/home/matt/git/nixos/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
    bazel
# a list of nixos modules affected by the problem
module:
```

cc @Profpatsch @kalbasit @guibou @uri-canva

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70219
