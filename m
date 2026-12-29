From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] eigen_5: add {pkg,cmake}ConfigModules and tests
Date: Tue, 29 Dec 2026 01:02:30 +0000
Message-ID: <608758.patch.9ff1d41d1c43@nixpkgs.nixlore.dev>
In-Reply-To: <608758@nixpkgs.nixlore.dev>
References: <608758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608758/commits/9ff1d41d1c43a77b9419d9e012691fe65ba6e0ae
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigen_5/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ei/eigen_5/package.nix b/pkgs/by-name/ei/eigen_5/package.nix
index a3af1ffc779a..3fee03d6846c 100644
--- a/pkgs/by-name/ei/eigen_5/package.nix
+++ b/pkgs/by-name/ei/eigen_5/package.nix
@@ -11,6 +11,9 @@
   cmake,
   graphviz,
 
+  # passthru
+  testers,
+
   withDoc ? true, # upstream disable for cross, even if it seems to build fine
 }:
 
@@ -61,7 +64,17 @@ stdenv.mkDerivation (finalAttrs: {
   # tests are super long and mostly flaky
   doCheck = false;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
 
   meta = {
     homepage = "https://libeigen.gitlab.io/";
@@ -74,5 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
       raskin
     ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "eigen3" ];
+    cmakeConfigModules = [ "Eigen3" ];
   };
 })
