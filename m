From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.term-image: migrate to finalAttrs
Date: Sun, 20 Dec 2026 16:13:36 +0000
Message-ID: <605109.patch.5114683afc86@nixpkgs.nixlore.dev>
In-Reply-To: <605109@nixpkgs.nixlore.dev>
References: <605109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605109/commits/5114683afc86a1093a539689ccbd06dbf407fdf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/term-image/default.nix          | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/term-image/default.nix b/pkgs/development/python-modules/term-image/default.nix
index b3f44f9c8943..19bb7a794015 100644
--- a/pkgs/development/python-modules/term-image/default.nix
+++ b/pkgs/development/python-modules/term-image/default.nix
@@ -9,7 +9,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "term-image";
   version = "0.7.3";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "AnonymouX47";
     repo = "term-image";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-G6e3/3s0YMaWPC4kVPTzkTJpq0laEheRPuypEJBbg+w=";
   };
 
@@ -27,9 +27,7 @@ buildPythonPackage rec {
       --replace-fail '"error"' '#"error"'
   '';
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     requests
@@ -45,7 +43,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
   ]
-  ++ optional-dependencies.urwid;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTestPaths = [
     # test_url needs online access
@@ -57,8 +55,8 @@ buildPythonPackage rec {
   meta = {
     description = "Display images in the terminal with python";
     homepage = "https://github.com/AnonymouX47/term-image";
-    changelog = "https://github.com/AnonymouX47/term-image/releases/tag/v${version}";
+    changelog = "https://github.com/AnonymouX47/term-image/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ liff ];
   };
-}
+})
