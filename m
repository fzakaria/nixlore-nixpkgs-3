From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rubicon-objc: 0.5.3 -> 0.6.0
Date: Thu, 03 Dec 2026 22:08:26 +0000
Message-ID: <597229.patch.730dce8634e3@nixpkgs.nixlore.dev>
In-Reply-To: <597229@nixpkgs.nixlore.dev>
References: <597229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597229/commits/730dce8634e3eb3ad13cb8725a746e37c937ff43
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/rubicon-objc/default.nix   | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/rubicon-objc/default.nix b/pkgs/development/python-modules/rubicon-objc/default.nix
index 311e0211b0de..f540c224bb05 100644
--- a/pkgs/development/python-modules/rubicon-objc/default.nix
+++ b/pkgs/development/python-modules/rubicon-objc/default.nix
@@ -7,16 +7,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "rubicon-objc";
-  version = "0.5.3";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beeware";
     repo = "rubicon-objc";
-    tag = "v${version}";
-    hash = "sha256-h2KMfV6vduhO0AsMNiZ+nFJubhrrt4rNXpdngelDMpU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-73OOVBw/7DYIlCGvpCpjfm6KeDOsOTGMGPjqeXrR5bI=";
   };
 
   postPatch = ''
@@ -30,11 +30,16 @@ buildPythonPackage rec {
   ];
 
   preCheck = ''
-    make -C tests/objc
+    make darwin
   '';
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = [
+    # Fatal Python error: Aborted (NSApplication cannot run in the sandbox)
+    "test_cocoa_lifecycle"
+  ];
+
   pythonImportsCheck = [ "rubicon.objc" ];
 
   __darwinAllowLocalNetworking = true;
@@ -42,9 +47,9 @@ buildPythonPackage rec {
   meta = {
     description = "Bridge interface between Python and Objective-C";
     homepage = "https://github.com/beeware/rubicon-objc/";
-    changelog = "https://github.com/beeware/rubicon-objc/releases/tag/${src.tag}";
+    changelog = "https://github.com/beeware/rubicon-objc/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ natsukium ];
     platforms = lib.platforms.darwin;
   };
-}
+})
