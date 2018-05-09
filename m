From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build tensorflow 1.6.0
Date: Wed, 09 May 2018 08:29:47 +0000
Message-ID: <40211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40211
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cannot compile tensorflow 1.6.0

### Steps to reproduce

Apply the following patch and attempt to compile tensorflow.

```
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 8d2d6fa9c14..e6704dec89e 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -31,7 +31,7 @@ let
 
   tfFeature = x: if x then "1" else "0";
 
-  version = "1.5.0";
+  version = "1.6.0";
 
   pkg = buildBazelPackage rec {
     name = "tensorflow-build-${version}";
@@ -101,7 +101,7 @@ let
         rm -rf $bazelOut/external/{bazel_tools,\@bazel_tools.marker,local_*,\@local_*}
       '';
 
-      sha256 = "1nc98aqrp14q7llypcwaa0kdn9xi7r0p1mnd3vmmn1m299py33ca";
+      sha256 = "0dzqpw9j68hr4ca9jmxr9s540y3bbbipzrzdkyfk9c9v1ckfb2ng";
     };
 
     buildAttrs = {
```

Here is the tail of the build:

```
WARNING: The following configs were expanded more than once: [cuda]. For repeatable flags, repeats are counted twice and may lead to unexpected behavior.
Loading: 
Loading: 0 packages loaded
Loading: 0 packages loaded
    currently loading: tensorflow/tools/pip_package
Analyzing: target //tensorflow/tools/pip_package:build_pip_package (1 packages loaded)
Analyzing: target //tensorflow/tools/pip_package:build_pip_package (1 packages loaded)
ERROR: /tmp/nix-build-tensorflow-build-1.6.0.drv-0/output/external/jpeg/BUILD:122:12: Illegal ambiguous match on configurable attribute "deps" in @jpeg//:jpeg:
@jpeg//:k8
@jpeg//:armeabi-v7a
Multiple matches are not allowed unless one is unambiguously more specialized.
ERROR: Analysis of target '//tensorflow/tools/pip_package:build_pip_package' failed; build aborted: 

/tmp/nix-build-tensorflow-build-1.6.0.drv-0/output/external/jpeg/BUILD:122:12: Illegal ambiguous match on configurable attribute "deps" in @jpeg//:jpeg:
@jpeg//:k8
@jpeg//:armeabi-v7a
Multiple matches are not allowed unless one is unambiguously more specialized.
INFO: Elapsed time: 23.263s
FAILED: Build did NOT complete successfully (119 packages loaded)
builder for ‘/nix/store/bqrly2arcn5q37hp0m1kbha8b59bp3vm-tensorflow-build-1.6.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/43flgdj5qjgf13bsmr3a4ghi3bjg5zwz-python3.6-tensorflow-1.6.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/8mv8ssshmn5754zj4x6if1550bzj70pi-python3-3.6.5-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/8mv8ssshmn5754zj4x6if1550bzj70pi-python3-3.6.5-env.drv’ failed
/usr/local/bin/nix-shell: failed to build all dependencies
Makefile:2: recipe for target 'test' failed
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
error: undefined variable ‘nix-info’ at (string):1:66
(use ‘--show-trace’ to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40211
