From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.aistore: 1.26.0 -> 2.2.0
Date: Mon, 28 Dec 2026 00:54:50 +0000
Message-ID: <608285.patch.ed5a9c9fdc11@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/ed5a9c9fdc1114ac9c016936ad926aac9a79eb94
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aistore/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aistore/default.nix b/pkgs/development/python-modules/aistore/default.nix
index c1935cce94db..b47fe054cb66 100644
--- a/pkgs/development/python-modules/aistore/default.nix
+++ b/pkgs/development/python-modules/aistore/default.nix
@@ -36,23 +36,20 @@
   # pytorch:
   alive-progress,
   torch,
-  torchdata,
   webdataset,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "aistore";
-  version = "1.26.0";
+  version = "2.2.0";
   pyproject = true;
 
   # Tags on GitHub do not match
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-eTbWh6ItlELF57ilQ8wOJ5A1PmX8c0suV8ms2Zh73GM=";
+    hash = "sha256-tThktvEY8CtIM7OBvS2Ksh3hAxZq6aRSZ9u27u6BfRY=";
   };
 
-  pythonRelaxDeps = [ "xxhash" ];
-
   build-system = [
     hatchling
   ];
@@ -91,7 +88,6 @@ buildPythonPackage (finalAttrs: {
     pytorch = [
       alive-progress
       torch
-      torchdata
       webdataset
     ];
   };
