From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/61] bazel: run the tests on all supported platforms
Date: Thu, 13 Jun 2019 12:23:51 +0000
Message-ID: <63078.patch.5d238e45de84@nixpkgs.nixlore.dev>
In-Reply-To: <63078@nixpkgs.nixlore.dev>
References: <63078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63078/commits/5d238e45de842e8cc82467adb294e00e399cdbae
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
index 28a48dead080..aa007eb555e8 100644
--- a/pkgs/development/tools/build-managers/bazel/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/default.nix
@@ -93,6 +93,8 @@ let
   # Java toolchain used for the build and tests
   javaToolchain = "@bazel_tools//tools/jdk:toolchain_host${buildJdkName}";
 
+  platforms = lib.platforms.linux ++ lib.platforms.darwin;
+
 in
 stdenv.mkDerivation rec {
 
@@ -103,7 +105,7 @@ stdenv.mkDerivation rec {
     description = "Build tool that builds code quickly and reliably";
     license = licenses.asl20;
     maintainers = [ maintainers.mboes ];
-    platforms = platforms.linux ++ platforms.darwin;
+    inherit platforms;
   };
 
   # Additional tests that check bazel’s functionality. Execute
@@ -115,6 +117,7 @@ stdenv.mkDerivation rec {
     let
       runLocal = name: attrs: script: runCommandCC name ({
         preferLocalBuild = true;
+        meta.platforms = platforms;
       } // attrs) script;
 
       # bazel wants to extract itself into $install_dir/install every time it runs,
