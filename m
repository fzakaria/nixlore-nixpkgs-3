From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: building with bazel
Date: Sun, 19 Mar 2017 16:32:26 +0000
Message-ID: <24063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24063
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to add [google/re2](https://github.com/google/re2/tree/master/re2) to the [libraries](https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/libraries).

I saw that re2 was not available yet, I decided to give it a shot.

```
git clone git@github.com:google/re2.git
cd re2
nix-env -i bazel
bazel build re2
```

```
INFO: Found 1 target...
ERROR: /home/gui/re/re2/BUILD:11:1: Linking of rule '//:re2' failed: Process exited with status 1 [sandboxed].
src/main/tools/linux-sandbox-pid1.cc:598: "execvp(/usr/bin/ar, 0x9cbc70)": No such file or directory
Use --strategy=CppLink=standalone to disable sandboxing for the failing actions.
Target //:re2 failed to build
Use --verbose_failures to see the command lines of failed build steps.
INFO: Elapsed time: 9.889s, Critical Path: 6.76s
```

I'm new to Bazel, I took a look to the documentation. It look like I need to use a [custom toolchain](https://github.com/bazelbuild/bazel/wiki/Building-with-a-custom-toolchain#introduction).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24063
