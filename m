From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.loca: modernize
Date: Tue, 29 Dec 2026 10:23:48 +0000
Message-ID: <608869.patch.7fbfb8326aea@nixpkgs.nixlore.dev>
In-Reply-To: <608869@nixpkgs.nixlore.dev>
References: <608869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608869/commits/7fbfb8326aea60db1902ca3cc5c21e6bda3a5921
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229102348.HSrGNaOL1BLmP6CEnWSyHS45s23RZ8E1wqT0czE30ug@z>

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/development/python-modules/loca/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/loca/default.nix b/pkgs/development/python-modules/loca/default.nix
index 9f00f82f7225..5a0cd43aa06e 100644
--- a/pkgs/development/python-modules/loca/default.nix
+++ b/pkgs/development/python-modules/loca/default.nix
@@ -5,7 +5,7 @@
   flit-core_3,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "loca";
   version = "2.0.1";
   pyproject = true;
@@ -13,11 +13,11 @@ buildPythonPackage rec {
   src = fetchFromSourcehut {
     owner = "~cnx";
     repo = "loca";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-D/FkukYDAqwwa412lFKVoDb9f+BO/yzDtwE1PniN0tA=";
   };
 
-  nativeBuildInputs = [ flit-core_3 ];
+  build-system = [ flit-core_3 ];
 
   doCheck = false; # all checks are static analyses
   pythonImportsCheck = [ "loca" ];
@@ -28,4 +28,4 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl3Plus;
     maintainers = [ lib.maintainers.McSinyx ];
   };
-}
+})
