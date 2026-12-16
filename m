From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblqr1: enable strictDeps, enable structuredAttrs, modernize
Date: Wed, 16 Dec 2026 10:37:53 +0000
Message-ID: <603146.patch.f781a486da81@nixpkgs.nixlore.dev>
In-Reply-To: <603146@nixpkgs.nixlore.dev>
References: <603146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603146/commits/f781a486da8137a1863254a6880c1eb9e320ec32
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblqr1/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liblqr1/package.nix b/pkgs/by-name/li/liblqr1/package.nix
index fbfd9bf0d8bf..cebb3f9a0b1e 100644
--- a/pkgs/by-name/li/liblqr1/package.nix
+++ b/pkgs/by-name/li/liblqr1/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   glib,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "carlobaldassi";
     repo = "liblqr";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RN58r9AUceziWfZBqyAjjPXrdfilR6cxn3FzQxiQEdE=";
   };
 
@@ -30,6 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   propagatedBuildInputs = [ glib ];
 
+  strictDeps = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "http://liblqr.wikidot.com";
     description = "Seam-carving C/C++ library called Liquid Rescaling";
@@ -38,5 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
       gpl3
       lgpl3
     ];
+    pkgConfigModules = [ "lqr-1" ];
   };
 })
