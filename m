From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila@dorn.haus>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headroom: 0.46.0 -> 0.47.0
Date: Fri, 01 Jan 2027 00:06:51 +0000
Message-ID: <609985.patch.1f3f44a4c02b@nixpkgs.nixlore.dev>
In-Reply-To: <609985@nixpkgs.nixlore.dev>
References: <609985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609985/commits/1f3f44a4c02bab9c9cc01e551699bdbb51fc883c
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/headroomlabs-ai/headroom/compare/v0.46.0...v0.47.0

Changelog: https://github.com/headroomlabs-ai/headroom/releases/tag/v0.47.0
---
 pkgs/by-name/he/headroom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
index 9e73032b7a28..4811f656242e 100644
--- a/pkgs/by-name/he/headroom/package.nix
+++ b/pkgs/by-name/he/headroom/package.nix
@@ -109,7 +109,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "headroom";
-  version = "0.46.0";
+  version = "0.47.0";
   pyproject = true;
 
   # Many tests bind local sockets
@@ -119,7 +119,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "headroomlabs-ai";
     repo = "headroom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qECM4aUQc9BS2hzwt5oXf9nyNccXfd9y3UmNSD64Z2g=";
+    hash = "sha256-XQp3Fm7uNpjTBsPSejGJJHmUbCFWV5aL1yfe71gXILo=";
   };
 
   patches = [
@@ -131,7 +131,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-F0eNPLA6d87nNi8iU73Yt+AU5r6xlcBMeyB0yJtiZVQ=";
+    hash = "sha256-g+A976FsVWCx21eAYZpIbG0KsTsv4hsg+MOkfHDrEtY=";
   };
 
   build-system = [
