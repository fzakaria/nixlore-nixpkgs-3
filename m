From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidjson: enable structuredAttrs, modernize
Date: Wed, 16 Dec 2026 18:27:05 +0000
Message-ID: <603327.patch.070c1af8bee2@nixpkgs.nixlore.dev>
In-Reply-To: <603327@nixpkgs.nixlore.dev>
References: <603327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603327/commits/070c1af8bee2a91cfa17ebd321307528061b7939
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidjson/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/ra/rapidjson/package.nix b/pkgs/by-name/ra/rapidjson/package.nix
index e39ef0c225af..0d433be6cbcc 100644
--- a/pkgs/by-name/ra/rapidjson/package.nix
+++ b/pkgs/by-name/ra/rapidjson/package.nix
@@ -8,6 +8,7 @@
   gtest,
   unstableGitUpdater,
   valgrind,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -86,8 +87,18 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = unstableGitUpdater {
       tagPrefix = "v";
     };
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Fast JSON parser/generator for C++ with both SAX/DOM style API";
     homepage = "http://rapidjson.org/";
@@ -97,5 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
       lib.maintainers.dotlambda
       lib.maintainers.tobim
     ];
+    pkgConfigModules = [ "RapidJSON" ];
+    cmakeConfigModules = [ "RapidJSON" ];
   };
 })
