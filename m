From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.internetarchive: 5.11.1 -> 5.13.0
Date: Fri, 01 Jan 2027 00:23:17 +0000
Message-ID: <609991.patch.7a39ff061894@nixpkgs.nixlore.dev>
In-Reply-To: <609991@nixpkgs.nixlore.dev>
References: <609991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609991/commits/7a39ff06189427380916adcc4458e7b5b68f3475
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/internetarchive/default.nix       | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/internetarchive/default.nix b/pkgs/development/python-modules/internetarchive/default.nix
index 0eb3574e6c96..66b04fce7c22 100644
--- a/pkgs/development/python-modules/internetarchive/default.nix
+++ b/pkgs/development/python-modules/internetarchive/default.nix
@@ -2,29 +2,33 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
+  hatch-vcs,
   pytestCheckHook,
   requests,
   jsonpatch,
   schema,
   responses,
-  setuptools,
   tqdm,
   urllib3,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "internetarchive";
-  version = "5.11.1";
+  version = "5.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jjjake";
     repo = "internetarchive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K7QTpC8DwRYLzGYu6LPNamleUCFv5os/WZ47WKHH4dA=";
+    hash = "sha256-/ztXHwr9ZwCtHG5tD8hVkS23oXfUKqHmulrGmPrqNJM=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
   dependencies = [
     tqdm
