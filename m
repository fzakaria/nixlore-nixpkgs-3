From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] buildenv: inherit lib functions into global scope
Date: Mon, 11 May 2026 20:14:52 +0000
Message-ID: <519141.patch.f85d744458c5@nixpkgs.nixlore.dev>
In-Reply-To: <519141@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141/commits/f85d744458c5621fef3006811c4f521ec9eb55af
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/buildenv/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 797126aa7644..4eeb819d7e65 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -10,10 +10,15 @@
 }:
 
 let
+  inherit (lib)
+    concatMap
+    optionalString
+    ;
+  inherit (lib.meta) defaultPriority;
+
   builder = replaceVars ./builder.pl {
     inherit (builtins) storeDir;
   };
-  inherit (lib) concatMap;
 in
 
 # Backward compatibility for deprecated custom overrider <env-pkg>.override
@@ -128,14 +133,14 @@ lib.makeOverridable (
             ++ concatMap (
               outName: if drv ? ${outName} then [ drv.${outName} ] else [ ]
             ) finalAttrs.extraOutputsToInstall;
-          priority = drv.meta.priority or lib.meta.defaultPriority;
+          priority = drv.meta.priority or defaultPriority;
           # Silently use the original `paths` if `passthru.paths` is missing.
         }) finalAttrs.passthru.paths or paths;
 
-        extraPathsFrom = lib.optionalString finalAttrs.includeClosures (
+        extraPathsFrom = optionalString finalAttrs.includeClosures (
           # filter all null elements and concatenate the output paths together
           # in the final closure
-          writeClosure (lib.concatMap (p: if p == null then [ ] else p.paths) finalAttrs.chosenOutputs)
+          writeClosure (concatMap (p: if p == null then [ ] else p.paths) finalAttrs.chosenOutputs)
         );
 
         preferLocalBuild = derivationArgs.preferLocalBuild or true;
