From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.yaxmldiff: 0.2.0 -> 0.3.0
Date: Tue, 22 Dec 2026 17:52:34 +0000
Message-ID: <606050.patch.44cce4757133@nixpkgs.nixlore.dev>
In-Reply-To: <606050@nixpkgs.nixlore.dev>
References: <606050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606050/commits/44cce4757133c6a6f831adc9cf25b92d92a3d250
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/yaxmldiff/default.nix         | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/yaxmldiff/default.nix b/pkgs/development/python-modules/yaxmldiff/default.nix
index a321c78e15d6..209ce510b4d5 100644
--- a/pkgs/development/python-modules/yaxmldiff/default.nix
+++ b/pkgs/development/python-modules/yaxmldiff/default.nix
@@ -6,20 +6,22 @@
   hatchling,
   hatch-fancy-pypi-readme,
   # dependencies
+  cappa,
   lxml,
+  inline-snapshot,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "yaxmldiff";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "latk";
     repo = "yaxmldiff.py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AOXnK1d+b/ae50ofBfgxiDS6Dj6TIeHMrE9ME95Yj1Q=";
+    hash = "sha256-bLqb/a0z7jajo2XUdvAJckLKyUC6KDByvd3yKVlps5c=";
   };
 
   build-system = [
@@ -27,9 +29,15 @@ buildPythonPackage (finalAttrs: {
     hatch-fancy-pypi-readme
   ];
 
-  dependencies = [ lxml ];
+  dependencies = [
+    cappa
+    lxml
+  ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    inline-snapshot
+    pytestCheckHook
+  ];
 
   meta = {
     description = "Yet Another XML Differ";
