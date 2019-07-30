From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] address pr comments
Date: Tue, 30 Jul 2019 20:34:30 +0000
Message-ID: <65613.patch.ffcc95acbcf0@nixpkgs.nixlore.dev>
In-Reply-To: <65613@nixpkgs.nixlore.dev>
References: <65613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65613/commits/ffcc95acbcf0f8559d7a4fa90c09b11d5d9921a4
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/datatable/default.nix      | 33 +++++++++----------
 .../datatable/hardcode-library-paths.patch    |  2 +-
 2 files changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
index 6d5e90da980c..200ebef1faaa 100644
--- a/pkgs/development/python-modules/datatable/default.nix
+++ b/pkgs/development/python-modules/datatable/default.nix
@@ -1,15 +1,16 @@
-{ stdenv
-, lib
+{ blessed
 , buildPythonPackage
 , fetchPypi
-, pythonOlder
-, llvm
-, openmp
+, lib
 , libcxx
 , libcxxabi
-, typesentry
-, blessed
+, llvm
+, openmp
 , pytest
+, pythonOlder
+, stdenv
+, substituteAll
+, typesentry
 }:
 
 buildPythonPackage rec {
@@ -26,18 +27,16 @@ buildPythonPackage rec {
     # the native dependencies to the build directory.
     ./remove-compiler-monkeypatch_disable-native-relocation.patch
   ] ++ lib.optionals stdenv.isDarwin [
-    # Replace the library auto-detection with hardcoded paths. These paths are
-    # then replaced by the following postPatch.
-    ./hardcode-library-paths.patch
+    # Replace the library auto-detection with hardcoded paths.
+    (substituteAll {
+      src = ./hardcode-library-paths.patch;
+
+      libomp_dylib = "${lib.getLib openmp}/lib/libomp.dylib";
+      libcxx_dylib = "${lib.getLib libcxx}/lib/libc++.1.dylib";
+      libcxxabi_dylib = "${lib.getLib libcxxabi}/lib/libc++abi.dylib";
+    })
   ];
 
-  postPatch = lib.optionalString stdenv.isDarwin ''
-    substituteInPlace ci/setup_utils.py \
-      --subst-var-by libomp.dylib ${lib.getLib openmp}/lib/libomp.dylib \
-      --subst-var-by libc++.1.dylib ${lib.getLib libcxx}/lib/libc++.1.dylib \
-      --subst-var-by libc++abi.dylib ${lib.getLib libcxxabi}/lib/libc++abi.dylib
-  '';
-
   disabled = pythonOlder "3.5";
 
   propagatedBuildInputs = [ typesentry blessed ];
diff --git a/pkgs/development/python-modules/datatable/hardcode-library-paths.patch b/pkgs/development/python-modules/datatable/hardcode-library-paths.patch
index 6f9cb54b3dc2..76c2f0e1dd7f 100644
--- a/pkgs/development/python-modules/datatable/hardcode-library-paths.patch
+++ b/pkgs/development/python-modules/datatable/hardcode-library-paths.patch
@@ -37,7 +37,7 @@ index 66b385a..6255af0 100644
 -            else:
 -                log.fatal("`locate` command returned the following error:\n%s"
 -                          % stderr.decode())
-+        resolved = ["@libomp.dylib@", "@libc++.1.dylib@", "@libc++abi.dylib@"]
++        resolved = ["@libomp_dylib@", "@libcxx_dylib@", "@libcxxabi_dylib@"]
          return resolved
  
  
