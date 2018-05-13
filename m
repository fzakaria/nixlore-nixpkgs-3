From: "Satoshi Shishiku" <satoshi.shishiku@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mkChangedOptionModule: don't set default value for 'from'
Date: Sun, 13 May 2018 12:49:28 +0000
Message-ID: <40434.patch.07cfa1a67e38@nixpkgs.nixlore.dev>
In-Reply-To: <40434@nixpkgs.nixlore.dev>
References: <40434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40434/commits/07cfa1a67e387e833fc4ee96c1484c333bd8c8fd
X-GitHub-Login: sshisk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Be able to test aliased options with isDefined.
---
 lib/modules.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 6c8033322a54..848de12d30f7 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -647,7 +647,17 @@ rec {
      result of the change function
   */
   mkChangedOptionModule = from: to: changeFn:
-    mkMergedOptionModule [ from ] to changeFn;
+    { config, options, ... }:
+    { options = setAttrByPath from (mkOption {
+        visible = false;
+      });
+      config =
+        let opt = getAttrFromPath from options; in {
+          warnings =
+            optional opt.isDefined
+              "The option `${showOption from}' defined in ${showFiles opt.files} has been changed to `${showOption to}' that has a different type. Please read `${showOption to}' documentation and update your configuration accordingly.";
+        } // setAttrByPath to (mkIf opt.isDefined (changeFn config));
+    };
 
   /* Like ‘mkRenamedOptionModule’, but doesn't show a warning. */
   mkAliasOptionModule = from: to: doRename {
