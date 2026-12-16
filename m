From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rapidjson: add pkgConfigModules/cmakeConfigModules and testers
Date: Wed, 16 Dec 2026 18:27:06 +0000
Message-ID: <603327.patch.d28c6702ded6@nixpkgs.nixlore.dev>
In-Reply-To: <603327@nixpkgs.nixlore.dev>
References: <603327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603327/commits/d28c6702ded683254d0be1203d150fad53d48d08
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidjson/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ra/rapidjson/package.nix b/pkgs/by-name/ra/rapidjson/package.nix
index 399c68980122..0d433be6cbcc 100644
--- a/pkgs/by-name/ra/rapidjson/package.nix
+++ b/pkgs/by-name/ra/rapidjson/package.nix
@@ -8,6 +8,7 @@
   gtest,
   unstableGitUpdater,
   valgrind,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -86,6 +87,14 @@ stdenv.mkDerivation (finalAttrs: {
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
 
   __structuredAttrs = true;
@@ -99,5 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
       lib.maintainers.dotlambda
       lib.maintainers.tobim
     ];
+    pkgConfigModules = [ "RapidJSON" ];
+    cmakeConfigModules = [ "RapidJSON" ];
   };
 })
