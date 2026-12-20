From: "Sergey" <merdedok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jextract: 0-unstable-2025-11-12 -> 0-unstable-2026-10-14
Date: Sun, 20 Dec 2026 19:35:10 +0000
Message-ID: <605179.patch.75bea6c30d86@nixpkgs.nixlore.dev>
In-Reply-To: <605179@nixpkgs.nixlore.dev>
References: <605179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605179/commits/75bea6c30d86553643c70a201ad31ff03566d35b
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jextract/copy_lib_clang.patch | 14 +++++++-------
 pkgs/by-name/je/jextract/package.nix          | 16 +++++++++++++---
 2 files changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/je/jextract/copy_lib_clang.patch b/pkgs/by-name/je/jextract/copy_lib_clang.patch
index 5c636b5ea21c..20f5f6a23036 100644
--- a/pkgs/by-name/je/jextract/copy_lib_clang.patch
+++ b/pkgs/by-name/je/jextract/copy_lib_clang.patch
@@ -1,13 +1,13 @@
 diff --git a/build.gradle b/build.gradle
-index 9ce544a..9445e97 100644
+index 03c70e4..4914275 100644
 --- a/build.gradle
 +++ b/build.gradle
-@@ -76,7 +76,7 @@ task copyLibClang(type: Sync) {
-     // make sure we only pick up the "real" shared library file from LLVM installation
+@@ -77,7 +77,7 @@ task copyLibClang(type: Sync) {
      // (e.g. exclude symlinks on Linux)
-     def clang_path_include = (Os.isFamily(Os.FAMILY_UNIX) && !Os.isFamily(Os.FAMILY_MAC)) ?
--            "libclang.so.${clang_version}" : "*clang*"
-+            "libclang.so*" : "*clang*"
- 
+     def isAix = Os.isName("AIX") || Os.isName("aix")
+     def isUnixNotMac  = Os.isFamily(Os.FAMILY_UNIX) && !Os.isFamily(Os.FAMILY_MAC)
+-    def clang_path_include = isAix  ? "libclang.a" : isUnixNotMac ? "libclang.so.${clang_version}" : "*clang*"
++    def clang_path_include = isAix  ? "libclang.a" : isUnixNotMac ? "libclang.so.*.*.*" : "*clang*"
      from("${libclang_dir}") {
          include(clang_path_include)
+         include("libLLVM.*")
diff --git a/pkgs/by-name/je/jextract/package.nix b/pkgs/by-name/je/jextract/package.nix
index 109d3ebb3b14..4e7f2250168c 100644
--- a/pkgs/by-name/je/jextract/package.nix
+++ b/pkgs/by-name/je/jextract/package.nix
@@ -6,17 +6,18 @@
   gradle,
   jdk25,
   llvmPackages,
+  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation {
   pname = "jextract";
-  version = "0-unstable-2025-11-12";
+  version = "0-unstable-2026-10-14";
 
   src = fetchFromGitHub {
     owner = "openjdk";
     repo = "jextract";
-    rev = "91fc954c46fac907cae6cd1417d835208c9df150";
-    hash = "sha256-RAK7A0BCFaYe/q1nCdvXk091bhSj9DKxg2uQfABk4eo=";
+    rev = "a2bc4e427842bfcc350ea873e90427440b3eed92";
+    hash = "sha256-dRZu+TWGISBBQxxVwluaq32irN7Hv+6DMzMG3OZtuHY=";
   };
 
   nativeBuildInputs = [
@@ -24,6 +25,13 @@ stdenv.mkDerivation {
     makeBinaryWrapper
   ];
 
+  __darwinAllowLocalNetworking = true;
+
+  # See: https://github.com/NixOS/nixpkgs/issues/581487
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
+  };
+
   gradleFlags = [
     "-Pllvm_home=${lib.getLib llvmPackages.libclang}"
     "-Pjdk_home=${jdk25}"
@@ -47,6 +55,8 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Tool which mechanically generates Java bindings from a native library headers";
     mainProgram = "jextract";
