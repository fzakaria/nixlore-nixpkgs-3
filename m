From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] npm2nix/patchSrc minor fix
Date: Wed, 20 Nov 2013 15:48:16 +0000
Message-ID: <1250.patch.a0a068060b38@nixpkgs.nixlore.dev>
In-Reply-To: <1250@nixpkgs.nixlore.dev>
References: <1250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1250/commits/a0a068060b3875cb9eea7ae09c75597cc416d450
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Shea Levy <shea@shealevy.com>
---
 pkgs/top-level/node-packages-generated.nix | 14 +++++++-------
 pkgs/top-level/node-packages.nix           |  2 +-
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/node-packages-generated.nix b/pkgs/top-level/node-packages-generated.nix
index 8ee7cca49e53..6ebf0ecfafc6 100644
--- a/pkgs/top-level/node-packages-generated.nix
+++ b/pkgs/top-level/node-packages-generated.nix
@@ -3383,7 +3383,7 @@
   by-version."everyauth"."0.4.5" = lib.makeOverridable self.buildNodePackage {
     name = "everyauth-0.4.5";
     src = [
-      (fetchurl {
+      (self.patchSource fetchurl {
         url = "http://registry.npmjs.org/everyauth/-/everyauth-0.4.5.tgz";
         sha1 = "282d358439d91c30fb4aa2320dc362edac7dd189";
       })
@@ -8424,13 +8424,13 @@
     passthru.names = [ "npm-user-validate" ];
   };
   by-spec."npm2nix"."*" =
-    self.by-version."npm2nix"."5.3.0";
-  by-version."npm2nix"."5.3.0" = lib.makeOverridable self.buildNodePackage {
-    name = "npm2nix-5.3.0";
+    self.by-version."npm2nix"."5.3.1";
+  by-version."npm2nix"."5.3.1" = lib.makeOverridable self.buildNodePackage {
+    name = "npm2nix-5.3.1";
     src = [
       (fetchurl {
-        url = "http://registry.npmjs.org/npm2nix/-/npm2nix-5.3.0.tgz";
-        sha1 = "ff5d66824033dd8815cc74c661ea30956eba2664";
+        url = "http://registry.npmjs.org/npm2nix/-/npm2nix-5.3.1.tgz";
+        sha1 = "f1a334e794e4faba821629d84c4d3d3555b6a15d";
       })
     ];
     buildInputs =
@@ -8449,7 +8449,7 @@
     ];
     passthru.names = [ "npm2nix" ];
   };
-  "npm2nix" = self.by-version."npm2nix"."5.3.0";
+  "npm2nix" = self.by-version."npm2nix"."5.3.1";
   by-spec."npmconf"."0.0.24" =
     self.by-version."npmconf"."0.0.24";
   by-version."npmconf"."0.0.24" = lib.makeOverridable self.buildNodePackage {
diff --git a/pkgs/top-level/node-packages.nix b/pkgs/top-level/node-packages.nix
index 56bcda57aa0d..3daaa262280f 100644
--- a/pkgs/top-level/node-packages.nix
+++ b/pkgs/top-level/node-packages.nix
@@ -19,7 +19,7 @@ rec {
       unpackFile ${src}
       chmod -R +w */
       mv */ package 2>/dev/null || true
-      sed -i -e "s/:\s*\"latest\"/:  \"*\"/" -e "s/:\s*\"git\(\+\(ssh\|http\|https\)\)\?\:\/\/[^\"]*\"/: \"*\"/" package/package.json
+      sed -i -e "s/:\s*\"latest\"/:  \"*\"/" -e "s/:\s*\"\(https\?\|git\(\+\(ssh\|http\|https\)\)\?\):\/\/[^\"]*\"/: \"*\"/" package/package.json
       mv */ $out
     '';
 
