From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/80] sideband: use default python3
Date: Wed, 16 Dec 2026 21:30:16 +0000
Message-ID: <603416.patch.4691469992c7@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/4691469992c77ea06b6aaccad2567426bf0fad2d
X-GitHub-Login: Steinhagen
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
