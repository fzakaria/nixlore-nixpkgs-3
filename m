From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make Bazel building the Bazel java-tutorial out of the box
Date: Thu, 30 Apr 2020 16:54:09 +0000
Message-ID: <86410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86410
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When following the [Bazel Java tutorial](https://docs.bazel.build/versions/master/tutorial/java.html), more steps and Bazel arguments are required to build the proposed example with Bazel coming from nixpkgs.

The tutorial can be reduced to this commands:
```
# Install Java 8 JDK.
$ export JAVA_HOME="$(dirname $(dirname $(realpath $(which javac))))"
$ bazel build //:ProjectRunner
```

While to build this project with Bazel from nixpkgs, I needed to specify the  `--host_javabase` to Bazel:
```
nix-shell -I nixpkgs=https://github.com/nixos/nixpkgs/archive/fce7562cf46727fdaf801b232116bc9ce0512049.tar.gz -p bazel -p jdk11_headless -p gcc
$ export CC=$(which gcc)
$ export JDK=$(dirname $(dirname $(which javac)))
$ echo ${JDK}
/nix/store/2mr83nlzf2zw6f1idi0x3r4bdx9s7z2c-openjdk-headless-11.0.6-ga
$ bazel build //:ProjectRunner --host_javabase=@bazel_tools//tools/jdk:absolute_javabase --define=ABSOLUTE_JAVABASE=${JDK}
```

**To Reproduce**

If I follow the tutorial, it fails with:
```
nix-shell -I nixpkgs=https://github.com/nixos/nixpkgs/archive/fce7562cf46727fdaf801b232116bc9ce0512049.tar.gz -p bazel -p jdk11_headless -p gcc
$ export CC=$(which gcc)
$ type -P javac
/nix/store/2mr83nlzf2zw6f1idi0x3r4bdx9s7z2c-openjdk-headless-11.0.6-ga/bin/javac
$ export JAVA_HOME="$(dirname $(dirname $(realpath $(which javac))))"
$ /nix/store/2mr83nlzf2zw6f1idi0x3r4bdx9s7z2c-openjdk-headless-11.0.6-ga/bin/javac
bazel build //:ProjectRunner
INFO: Build options --define and --host_javabase have changed, discarding analysis cache.
INFO: Analyzed target //:ProjectRunner (0 packages loaded, 331 targets configured).
INFO: Found 1 target...
ERROR: /home/lewo/.cache/bazel/_bazel_lewo/d784f1ca0f7dffa1c13b66ed45bdf65e/external/bazel_tools/tools/jdk/BUILD:314:1: Action external/bazel_tools/tools/jdk/platformclasspath_classes/DumpPlatformClassPath.class failed (Exit 1) javac failed: error executing command external/remotejdk11_linux/bin/javac -source 8 -target 8 -Xlint:-options -cp external/remotejdk11_linux/lib/tools.jar -d ... (remaining 2 argument(s) skipped)

Use --sandbox_debug to see verbose messages from the sandbox
src/main/tools/linux-sandbox-pid1.cc:427: "execvp(external/remotejdk11_linux/bin/javac, 0x191ea20)": No such file or directory
Target //:ProjectRunner failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 0.209s, Critical Path: 0.02s
INFO: 0 processes.
FAILED: Build did NOT complete successfully
```

**Expected behavior**

It would actually be really nice to be able to just follow the tutorial when using Bazel from nixpkgs.
How could we make our Bazel building this project without any additional command line arguments?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86410
