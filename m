From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] zxing-cpp: enable structuredAttrs, modernize
Date: Sat, 12 Dec 2026 15:19:13 +0000
Message-ID: <601400.patch.a213edf2b283@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/a213edf2b28385872eb02babd7dace11093f60e1
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151913.l190TbTwTYPl-8qxBIOCt45DI0Y1CuxOOy0NcoNf34c@z>

---
 pkgs/by-name/zx/zxing-cpp/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
index 7577c7613a16..b9b204dda08a 100644
--- a/pkgs/by-name/zx/zxing-cpp/package.nix
+++ b/pkgs/by-name/zx/zxing-cpp/package.nix
@@ -8,6 +8,7 @@
   libzint,
   pkg-config,
   stb,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,20 +42,28 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DZXING_BLACKBOX_TESTS=OFF"
-    "-DZXING_DEPENDENCIES=LOCAL"
-    "-DZXING_EXAMPLES=ON"
-    "-DZXING_USE_BUNDLED_ZINT=OFF"
+    (lib.cmakeBool "ZXING_BLACKBOX_TESTS" false)
+    (lib.cmakeFeature "ZXING_DEPENDENCIES" "LOCAL")
+    (lib.cmakeBool "ZXING_EXAMPLES" true)
+    (lib.cmakeBool "ZXING_USE_BUNDLED_ZINT" false)
     (lib.cmakeFeature "ZXING_WRITERS" "BOTH")
   ];
 
   passthru = {
     tests = {
       inherit (python3.pkgs) zxing-cpp;
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+      cmake-config = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+      };
     };
     updateScript = nix-update-script { };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/zxing-cpp/zxing-cpp";
     changelog = "https://github.com/zxing-cpp/zxing-cpp/releases/tag/${finalAttrs.src.rev}";
@@ -74,5 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
       qweered
     ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "zxing" ];
+    cmakeConfigModules = [ "ZXing" ];
   };
 })
