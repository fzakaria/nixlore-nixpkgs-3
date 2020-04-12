From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/31] some comments improvements
Date: Sun, 12 Apr 2020 20:51:13 +0000
Message-ID: <85103.patch.230044533d5b@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/230044533d5b8e9e0921a3c93778b3457d5b0544
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/neowrap.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/neowrap.nix b/pkgs/build-support/neowrap.nix
index 6e59ca5e1b9f..429f1d3179c5 100644
--- a/pkgs/build-support/neowrap.nix
+++ b/pkgs/build-support/neowrap.nix
@@ -4,6 +4,7 @@
 , extraPkgsByOverride ? []
 }:
 
+# A single pkg or a list of pkgs mainly packaged
 pkgList:
 
 let
@@ -25,7 +26,7 @@ let
       wrapOut = {
         XDG_DATA_DIRS = "$out/share";
       };
-      # If you want an environment variable have a single value and that's it,
+      # If you want an environment variable to have a single value and that's it,
       # put it here:
       singleValue = [
         "GDK_PIXBUF_MODULE_FILE"
@@ -52,7 +53,7 @@ let
       ) pkgs;
     allPkgs = (lib.lists.flatten pkgList) ++ extraPkgsByOverride ++ extraPkgs;
     allInputs = lib.lists.unique (lib.lists.flatten (getAllInputs allPkgs []));
-    # allInputs_ = builtins.trace "${builtins.toJSON allInputs}" allInputs;
+    # allInputs_ = builtins.trace "allInputs is: ${builtins.toJSON allInputs}" allInputs;
     # filter out of all the inputs the packages with the propagateEnv attribute
     envPkgs = builtins.filter (
       pkg:
@@ -84,8 +85,11 @@ let
     ;
     envInfo = map (
       pkg:
+      # for every package in envPkgs, do the following for every env key and value
       (lib.attrsets.mapAttrs (
+        # env var name
         name:
+        # env var value
         value:
         replaceAllOutputs {
           inherit pkg;
