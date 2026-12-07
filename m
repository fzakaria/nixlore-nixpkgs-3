From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/48] sideband: use default python3
Date: Mon, 07 Dec 2026 12:51:35 +0000
Message-ID: <598753.patch.ccc7844de7de@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/ccc7844de7ded9edb60a8650ae90b6767427ecdc
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sideband/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/sideband/package.nix b/pkgs/by-name/si/sideband/package.nix
index 0022730677d5..a6641a08e2e7 100644
--- a/pkgs/by-name/si/sideband/package.nix
+++ b/pkgs/by-name/si/sideband/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  python313Packages, # Require a working version of Kivy, which is not yet working with Python 3.14
+  python3Packages,
   fetchFromGitHub,
   versionCheckHook,
 }:
 
-python313Packages.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "sideband";
   version = "2.3.2";
   pyproject = true;
@@ -31,12 +31,12 @@ python313Packages.buildPythonApplication (finalAttrs: {
         ${finalAttrs.version}
   '';
 
-  build-system = with python313Packages; [
+  build-system = with python3Packages; [
     setuptools
   ];
 
   dependencies =
-    with python313Packages;
+    with python3Packages;
     [
       audioop-lts
       beautifulsoup4
