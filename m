From: "qbisicwate" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] basix, dolfinx: use testers.hasPkgConfigModules
Date: Tue, 22 Dec 2026 14:24:35 +0000
Message-ID: <605994.patch.e75519cfb897@nixpkgs.nixlore.dev>
In-Reply-To: <605994@nixpkgs.nixlore.dev>
References: <605994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605994/commits/e75519cfb8971096ac3c7bac13ae7f5a81a5e457
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142435.Eaq-kx7cVSsP31Optq3Yl-uqL0FdK7kzH1nqATmOLBY@z>

---
 pkgs/by-name/ba/basix/package.nix   | 16 +++-------------
 pkgs/by-name/do/dolfinx/package.nix | 17 ++++-------------
 2 files changed, 7 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ba/basix/package.nix b/pkgs/by-name/ba/basix/package.nix
index ac3555728d83..72bf2c09471f 100644
--- a/pkgs/by-name/ba/basix/package.nix
+++ b/pkgs/by-name/ba/basix/package.nix
@@ -6,7 +6,6 @@
   pkg-config,
   blas,
   lapack,
-  runCommand,
   testers,
 }:
 
@@ -43,18 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru.tests = {
-    # Unlike hasPkgConfigModules, also resolve Requires via --exists and --cflags --libs.
-    pkg-config =
-      runCommand "${finalAttrs.pname}-pkg-config-test"
-        {
-          nativeBuildInputs = [ pkg-config ];
-          buildInputs = [ finalAttrs.finalPackage ];
-        }
-        ''
-          pkg-config --exists basix
-          pkg-config --cflags --libs basix
-          touch $out
-        '';
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
     cmake-config = testers.hasCmakeConfigModules {
       package = finalAttrs.finalPackage;
     };
diff --git a/pkgs/by-name/do/dolfinx/package.nix b/pkgs/by-name/do/dolfinx/package.nix
index b4459d7ed476..96fdfc7a83f9 100644
--- a/pkgs/by-name/do/dolfinx/package.nix
+++ b/pkgs/by-name/do/dolfinx/package.nix
@@ -14,7 +14,7 @@
   python3Packages,
   basix,
   catch2_3,
-  runCommand,
+  testers,
   withParmetis ? false,
 }:
 let
@@ -80,18 +80,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru.tests = {
-    # Unlike hasPkgConfigModules, also resolve Requires via --exists and --cflags --libs.
-    pkg-config =
-      runCommand "${finalAttrs.pname}-pkg-config-test"
-        {
-          nativeBuildInputs = [ pkg-config ];
-          buildInputs = [ finalAttrs.finalPackage ];
-        }
-        ''
-          pkg-config --exists dolfinx
-          pkg-config --cflags --libs dolfinx
-          touch $out
-        '';
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
     unittests = stdenv.mkDerivation {
       pname = "${finalAttrs.pname}-unittests";
       inherit (finalAttrs) version src;
