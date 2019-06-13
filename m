From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/61] bazel: move the python test to `py_binary`
Date: Thu, 13 Jun 2019 12:23:49 +0000
Message-ID: <63078.patch.44f97b56d9cb@nixpkgs.nixlore.dev>
In-Reply-To: <63078@nixpkgs.nixlore.dev>
References: <63078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63078/commits/44f97b56d9cbf99fd22c751834cab731f34bec41
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`py_test` tries to download unnecessary dependencies at runtime. We
can just as well run it to check the assertion.

Upstream issue: https://github.com/bazelbuild/bazel/issues/8575
---
 .../tools/build-managers/bazel/python-bin-path-test.nix    | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/python-bin-path-test.nix b/pkgs/development/tools/build-managers/bazel/python-bin-path-test.nix
index 54ae154a6207..b78b736e47fa 100644
--- a/pkgs/development/tools/build-managers/bazel/python-bin-path-test.nix
+++ b/pkgs/development/tools/build-managers/bazel/python-bin-path-test.nix
@@ -22,7 +22,7 @@ let
       srcs = [ "lib.py" ],
     )
 
-    py_test(
+    py_binary(
       name = "bin",
       srcs = [ "bin.py" ],
       deps = [ ":lib" ],
@@ -46,10 +46,9 @@ let
     # about why to create a subdir for the workspace.
     cp -r ${workspaceDir} wd && chmod u+w wd && cd wd
     ${bazel}/bin/bazel \
-      test \
-        --test_output=errors \
+      run \
         --host_javabase='@local_jdk//:jdk' \
-        //...
+        //python:bin
 
     touch $out
   '';
