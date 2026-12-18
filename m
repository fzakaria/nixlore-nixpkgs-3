From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] rocqPackages.CertiRocq: put core theories first on Dune's load path
Date: Fri, 18 Dec 2026 10:28:01 +0000
Message-ID: <604141.patch.b6ef08141ed9@nixpkgs.nixlore.dev>
In-Reply-To: <604141@nixpkgs.nixlore.dev>
References: <604141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604141/commits/b6ef08141ed938cac8adc874c448ee0ae682c26a
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218102801.IIhrL_tRmgbuSDTHwI6a3FZnykEdsUFh3zVkloXlIYo@z>

---
 .../rocq-modules/CertiRocq/default.nix         | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocq-modules/CertiRocq/default.nix b/pkgs/development/rocq-modules/CertiRocq/default.nix
index 47b62d4d7dbb..f5341e1d87c0 100644
--- a/pkgs/development/rocq-modules/CertiRocq/default.nix
+++ b/pkgs/development/rocq-modules/CertiRocq/default.nix
@@ -50,13 +50,25 @@ let
   packages = {
     core = [ ];
     vanilla = [ "core" ];
-    compiler = [ "vanilla" ];
-    checker = [ "vanilla" ];
+    # Dune resolves the CertiRocq theory from the first matching directory.
+    # Put the core theories before packages that install only subdirectories.
+    compiler = [
+      "core"
+      "vanilla"
+    ];
+    checker = [
+      "core"
+      "vanilla"
+    ];
     cli = [
+      "core"
       "compiler"
       "checker"
     ];
-    voreader-plugin = [ "cli" ];
+    voreader-plugin = [
+      "core"
+      "cli"
+    ];
   };
 
   packageInfo = {
