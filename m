From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel-deps 2019-02-01 is broken
Date: Thu, 04 Apr 2019 11:38:47 +0000
Message-ID: <56389.c479862096@nixpkgs.nixlore.dev>
In-Reply-To: <56389@nixpkgs.nixlore.dev>
References: <56389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56389#issuecomment-479862096
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(copying over context from @kalbasit):
```
ERROR: /build/output/external/bazel_tools/tools/jdk/BUILD:188:1: SkylarkAction external/bazel_tools/tools/jdk/platformclasspath_classes/DumpPlatformClassPath.class failed (Exit 1) javac failed: error executing command external/remotejdk_linux/bin/javac -source 8 -target 8 -Xlint:-options -cp external/remotejdk_linux/lib/tools.jar -d bazel-out/host/bin/external/bazel_tools/tools/jdk/platformclasspath_classes ... (remaining 1 argument(s) skipped)
Use --sandbox_debug to see verbose messages from the sandbox
src/main/tools/linux-sandbox-pid1.cc:427: "execvp(external/remotejdk_linux/bin/javac, 0x4f5c10)": No such file or directory
Target //src/scala/com/github/johnynek/bazel_deps:parseproject_deploy.jar failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 24.515s, Critical Path: 0.09s
INFO: 1 process: 1 linux-sandbox.
FAILED: Build did NOT complete successfully
FAILED: Build did NOT complete successfully
builder for '/nix/store/dnjxdqnm32yzjsamxmmhz1yy3qszib9m-bazel-deps-2019-02-01.drv' failed with exit code 1
error: build of '/nix/store/dnjxdqnm32yzjsamxmmhz1yy3qszib9m-bazel-deps-2019-02-01.drv' failed
```

Here, it seems `remotejdk10_linux` does bring a `javac`, which obviously doesn't have the correct rpath to find all libraries linked against it, in that case `libz.so.1`:
```
⇒  ldd /home/flokli/.cache/bazel/_bazel_flokli/e4cbc0b05ff2f27dfbf9cc5c1bd13a99/execroot/com_github_johnynek_bazel_deps/external/remotejdk10_linux/bin/javac  
    linux-vdso.so.1 (0x00007ffc88ed6000)
    libz.so.1 => not found
    libpthread.so.0 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libpthread.so.0 (0x00007fba51bff000)
    libjli.so => /home/flokli/.cache/bazel/_bazel_flokli/e4cbc0b05ff2f27dfbf9cc5c1bd13a99/execroot/com_github_johnynek_bazel_deps/external/remotejdk10_linux/bin/../lib/jli/libjli.so (0x00007fba519f0000)
    libdl.so.2 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libdl.so.2 (0x00007fba519eb000)
    libc.so.6 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib/libc.so.6 (0x00007fba51835000)
    /lib64/ld-linux-x86-64.so.2 => /nix/store/681354n3k44r8z90m35hm8945vsp95h1-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007fba51c22000)
    libz.so.1 => not found
```

We can't really patchelf in between bazel builds, so an option would be to convince bazel to use the local jdk, similar to how it's done in the `bazel` derivation.
