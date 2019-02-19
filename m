From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: autodetect nix toolchain instead of Xcode one on macOS
Date: Tue, 19 Feb 2019 16:31:06 +0000
Message-ID: <56033.c465206542@nixpkgs.nixlore.dev>
In-Reply-To: <56033@nixpkgs.nixlore.dev>
References: <56033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56033#issuecomment-465206542
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review pr 56033` produces the following output:
```
builder for '/nix/store/c8n9njq6jmdiy4abjwz1rxizfidhmg9x-bazel-deps-2019-02-01.drv' failed with exit code 1; last 10 log lines:
  ERROR: /build/output/external/bazel_tools/tools/jdk/BUILD:188:1: SkylarkAction external/bazel_tools/tools/jdk/platformclasspath_classes/DumpPlatformClassPath.class failed (Exit 1) javac failed: error executing command external/remotejdk_linux/bin/javac -source 8 -target 8 -Xlint:-options -cp external/remotejdk_linux/lib/tools.jar -d bazel-out/host/bin/external/bazel_tools/tools/jdk/platformclasspath_classes ... (remaining 1 argument(s) skipped)
  
  Use --sandbox_debug to see verbose messages from the sandbox
  src/main/tools/linux-sandbox-pid1.cc:427: "execvp(external/remotejdk_linux/bin/javac, 0x4f5c10)": No such file or directory
  Target //src/scala/com/github/johnynek/bazel_deps:parseproject_deploy.jar failed to build
  Use --verbose_failures to see the command lines of failed build steps.
  INFO: Elapsed time: 18.244s, Critical Path: 0.41s
  INFO: 7 processes: 7 linux-sandbox.
  FAILED: Build did NOT complete successfully
  FAILED: Build did NOT complete successfully
cannot build derivation '/nix/store/0si8yncz9l72d2dja62ryf451pdcb4wk-env.drv': 1 dependencies couldn't be built
```
