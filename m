From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.cement: rec -> finalAttrs
Date: Thu, 31 Dec 2026 14:55:52 +0000
Message-ID: <609852.patch.cf78f0ad1de1@nixpkgs.nixlore.dev>
In-Reply-To: <609852@nixpkgs.nixlore.dev>
References: <609852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609852/commits/cf78f0ad1de1cf69690ee3a36809893726dcbef1
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231145552.LDcKn4RgWO-MDr0wKKT2616Oe5wDBkO0CzppnhYlE9E@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/cement/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cement/default.nix b/pkgs/development/python-modules/cement/default.nix
index 0899fbae7cdb..38059cf1cbcb 100644
--- a/pkgs/development/python-modules/cement/default.nix
+++ b/pkgs/development/python-modules/cement/default.nix
@@ -18,7 +18,7 @@
   watchdog,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cement";
   version = "3.0.16";
   pyproject = true;
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "datafolklabs";
     repo = "cement";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-oSVZrplmcZbN5engQ54f5siLNWoR13qcKuhxNA62jDU=";
   };
 
@@ -54,7 +54,7 @@ buildPythonPackage rec {
     pytestCheckHook
     requests
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   pythonImportsCheck = [ "cement" ];
 
@@ -78,9 +78,9 @@ buildPythonPackage rec {
   meta = {
     description = "CLI Application Framework for Python";
     homepage = "https://builtoncement.com/";
-    changelog = "https://github.com/datafolklabs/cement/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/datafolklabs/cement/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ eqyiel ];
     mainProgram = "cement";
   };
-}
+})
