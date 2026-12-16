From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glog: enable strictDeps, enable structuredAttrs, modernize
Date: Wed, 16 Dec 2026 18:17:56 +0000
Message-ID: <603321.patch.53e2fa911c6c@nixpkgs.nixlore.dev>
In-Reply-To: <603321@nixpkgs.nixlore.dev>
References: <603321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603321/commits/53e2fa911c6c009d195e01798fd7c667b12d8761
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glog/package.nix | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gl/glog/package.nix b/pkgs/by-name/gl/glog/package.nix
index 0a19f5e81440..9fb8bc509397 100644
--- a/pkgs/by-name/gl/glog/package.nix
+++ b/pkgs/by-name/gl/glog/package.nix
@@ -7,6 +7,7 @@
   gtest,
   perl,
   pkgsBuildHost,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,8 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "google";
     repo = "glog";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-+nwWP6VBmhgU7GCPSEGUzvUSCc48wXME181WpJ5ABP4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+nwWP6VBmhgU7GCPSEGUzvUSCc48wXME181WpJ5ABP4=";
   };
 
   postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
@@ -31,15 +32,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ gflags ];
 
+  strictDeps = true;
+
   cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
     # glog's custom FindUnwind.cmake module detects LLVM's unwind in case
     # stdenv.cc is clang. But the module doesn't get installed, causing
     # consumers of the CMake config file to fail at the configuration step.
     # Explicitly disabling unwind support sidesteps the issue.
-    "-DWITH_UNWIND=OFF"
+    (lib.cmakeBool "WITH_UNWIND" false)
     # Enable pkg-config support so that a `.pc` file is generated.
-    "-DWITH_PKGCONFIG=ON"
+    (lib.cmakeBool "WITH_PKGCONFIG" true)
   ];
 
   doCheck = true;
@@ -97,6 +100,17 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postCheck
     '';
 
+  passthru.tests = {
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/google/glog";
     license = lib.licenses.bsd3;
@@ -106,5 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
       nh2
       r-burns
     ];
+    pkgConfigModules = [ "libglog" ];
+    cmakeConfigModules = [ "glog" ];
   };
 })
