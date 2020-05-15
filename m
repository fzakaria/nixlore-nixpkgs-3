From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] go-modules: Add a regenGoMod option to run go tidy
Date: Fri, 15 May 2020 02:02:27 +0000
Message-ID: <87855.patch.495e35e0b3f4@nixpkgs.nixlore.dev>
In-Reply-To: <87855@nixpkgs.nixlore.dev>
References: <87855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87855/commits/495e35e0b3f4b2efda6d5dfceffe70c592ba3d4f
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 9baeefe1b2cb..3cb62209de9a 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -20,6 +20,8 @@
 , vendorSha256 ? null
 # Whether to delete the vendor folder supplied with the source.
 , deleteVendor ? false
+# Lots of packages don't have a good go.mod file, this regenerates it and uses it for downloading & building.
+, regenGoMod ? false
 
 , modSha256 ? null
 
@@ -47,6 +49,7 @@ let
   removeExpr = refs: ''remove-references-to ${lib.concatMapStrings (ref: " -t ${ref}") refs}'';
 
   deleteFlag = if deleteVendor then "true" else "false";
+  regenFlag = if regenGoMod then "true" else "false";
 
   go-modules = if vendorSha256 != null then go.stdenv.mkDerivation (let modArgs = {
 
@@ -83,6 +86,10 @@ let
         rm -rf vendor
       fi
 
+      if [ ${regenFlag} == "true" ]; then
+        go mod tidy
+      fi
+
       if [ -e vendor ]; then
         echo "vendor folder exists, please set 'vendorSha256=null;' or 'deleteVendor=true;' in your expression"
         exit 10
@@ -90,6 +97,10 @@ let
       go mod vendor
       mkdir -p vendor
 
+      if [ ${regenFlag} == "true" ]; then
+        cp go.mod vendor/go.mod
+      fi
+
       runHook postBuild
     '';
 
@@ -130,6 +141,9 @@ let
       if [ -n "${go-modules}" ]; then 
           rm -rf vendor
           ln -s ${go-modules} vendor
+          if [ ${regenFlag} == "true" ]; then
+            cp -f vendor/go.mod go.mod
+          fi
       fi
 
       runHook postConfigure
