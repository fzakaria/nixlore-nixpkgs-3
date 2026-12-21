From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.libcst: use finalAttrs
Date: Mon, 21 Dec 2026 06:14:05 +0000
Message-ID: <605356.patch.d06f82e80200@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/d06f82e80200fe1c006519c247f4bb4a924a3130
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/libcst/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
index 6111ddd54389..b5cd3e97eb6b 100644
--- a/pkgs/development/python-modules/libcst/default.nix
+++ b/pkgs/development/python-modules/libcst/default.nix
@@ -18,7 +18,7 @@
   ufmt,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "libcst";
   version = "1.10.0";
   pyproject = true;
@@ -26,12 +26,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Instagram";
     repo = "LibCST";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-g88/bZ6B1KlbKh8BskUKVSzrOM6d+j8GVk/8oxIEuAk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit
+    inherit (finalAttrs)
       pname
       version
       src
@@ -91,7 +91,7 @@ buildPythonPackage rec {
   meta = {
     description = "Concrete Syntax Tree (CST) parser and serializer library for Python";
     homepage = "https://github.com/Instagram/LibCST";
-    changelog = "https://github.com/Instagram/LibCST/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/Instagram/LibCST/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = with lib.licenses; [
       mit
       asl20
@@ -99,4 +99,4 @@ buildPythonPackage rec {
     ];
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
