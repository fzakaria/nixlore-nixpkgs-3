From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: 1.3.1 -> 1.4.1
Date: Sat, 10 Feb 2018 16:22:58 +0000
Message-ID: <34420.c364667659@nixpkgs.nixlore.dev>
In-Reply-To: <34420@nixpkgs.nixlore.dev>
References: <34420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34420#issuecomment-364667659
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp [This patch is all that's necessary to build on Darwin:](https://gist.github.com/lukeadams/920698566328d7fd8eeda7116f87b9a7)
```patch
From 5cbbb34a43cc431aeb40591042f3d61c31c88085 Mon Sep 17 00:00:00 2001
From: Luke Adams <luke.adams@belljar.io>
Date: Sat, 10 Feb 2018 10:18:50 -0600
Subject: [PATCH] tensorflow: move cudatoolkit_joined to top-level for clarity

allows for simplification of postFixup
---
 .../python-modules/tensorflow/default.nix          | 24 +++++++++++-----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 5c5d98e7ace..ff34d02c4fa 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -31,8 +31,18 @@ assert ! (stdenv.isDarwin && cudaSupport);
 # project's build system is an arcane beast based on
 # bazel. Untangling it and building the wheel from source is an open
 # problem.
+let
+  # cudatoolkit is split (see https://github.com/NixOS/nixpkgs/commit/bb1c9b027d343f2ce263496582d6b56af8af92e6)
+  # However this means that libcusolver is not loadable by tensor flow. So we undo the split here.
+  cudatoolkit_joined = symlinkJoin {
+    name = "unsplit_cudatoolkit";
+    paths = [
+      cudatoolkit.out
+      cudatoolkit.lib
+    ];
+   };
 
-buildPythonPackage rec {
+in buildPythonPackage rec {
   pname = "tensorflow";
   version = "1.4.1";
   name = "${pname}-${version}";
@@ -82,17 +92,7 @@ buildPythonPackage rec {
   # patchelf --shrink-rpath will remove the cuda libraries.
   postFixup = let
     rpath = stdenv.lib.makeLibraryPath
-      (if cudaSupport then
-        # cudatoolkit is split (see https://github.com/NixOS/nixpkgs/commit/bb1c9b027d343f2ce263496582d6b56af8af92e6)
-        # However this means that libcusolver is not loadable by tensor flow. So we undo the split here.
-        (let cudatoolkit_joined = symlinkJoin {
-          name = "unsplit_cudatoolkit";
-          paths = [ cudatoolkit.out
-                    cudatoolkit.lib ];};
-         in [ stdenv.cc.cc.lib zlib cudatoolkit_joined cudnn nvidia_x11 ])
-      else
-        [ stdenv.cc.cc.lib zlib ]
-      );
+      ([ stdenv.cc.cc.lib zlib ] ++ lib.optionals cudaSupport [ cudatoolkit_joined cudnn nvidia_x11 ]);
   in
   ''
     rrPath="$out/${python.sitePackages}/tensorflow/:${rpath}"
-- 
2.15.1
```
Also Tensorboard can be used by using an older python version, e.g.
`nix-shell -p python34Packages.tensorflow-tensorboard`
I just tested and you can combine this with `python36Packages.tensorflow` without issue
