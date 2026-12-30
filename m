From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qpsolvers: 4.13.0 -> 4.14.0
Date: Wed, 30 Dec 2026 00:01:03 +0000
Message-ID: <609204.patch.e75616381851@nixpkgs.nixlore.dev>
In-Reply-To: <609204@nixpkgs.nixlore.dev>
References: <609204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609204/commits/e7561638185167e4738b44a6de06ecb554fc5590
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qpsolvers/qpsolvers/compare/v4.13.0...v4.14.0

Changelog: https://github.com/qpsolvers/qpsolvers/blob/v4.14.0/CHANGELOG.md
---
 pkgs/development/python-modules/qpsolvers/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
index 7eb4ad025e03..aebd0ac37b58 100644
--- a/pkgs/development/python-modules/qpsolvers/default.nix
+++ b/pkgs/development/python-modules/qpsolvers/default.nix
@@ -29,16 +29,19 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "qpsolvers";
-  version = "4.13.0";
+  version = "4.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qpsolvers";
     repo = "qpsolvers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JgrfHyZ5bhD5XBuxZsASnmFU080XZs0EjdOOj5Lr1Hg=";
+    hash = "sha256-qm61oSWdOFzUjsuVHNFlws0xBaXrnpYgbuDI+1RPw4s=";
   };
 
+  pythonRelaxBuildSystem = [
+    "flit-core"
+  ];
   build-system = [ flit-core ];
 
   dependencies = [
