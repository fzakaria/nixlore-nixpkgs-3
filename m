From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.archinfo: 10.0.8 -> 10.0.10
Date: Mon, 28 Dec 2026 11:41:42 +0000
Message-ID: <608430.patch.0a1cf6f4d35b@nixpkgs.nixlore.dev>
In-Reply-To: <608430@nixpkgs.nixlore.dev>
References: <608430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608430/commits/0a1cf6f4d35bdd823f7bf9532d43638162292af5
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/archinfo/compare/v10.0.8...v10.0.10
---
 pkgs/development/python-modules/archinfo/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/archinfo/default.nix b/pkgs/development/python-modules/archinfo/default.nix
index 3e0b2f120bb4..f8e5473ad77f 100644
--- a/pkgs/development/python-modules/archinfo/default.nix
+++ b/pkgs/development/python-modules/archinfo/default.nix
@@ -11,7 +11,7 @@ buildPythonPackage (finalAttrs: {
   pname = "archinfo";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.8";
+  version = "10.0.10";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "angr";
     repo = "archinfo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pWY2kO7fcd9aQ8G5aNbXVRXmoljYFpfd6Bqd3FuhcsY=";
+    hash = "sha256-eiQPiEV8NH98Ikf94jBSKv6++j+wEL1mfZRxSicwVUE=";
   };
 
   build-system = [ setuptools ];
@@ -36,6 +36,7 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       connornelson
       fab
+      MishowHD
     ];
   };
 })
