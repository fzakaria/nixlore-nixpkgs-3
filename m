From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] spidermonkey: add pkgConfigModules and test
Date: Mon, 28 Dec 2026 15:59:33 +0000
Message-ID: <608549.patch.4a153b324db5@nixpkgs.nixlore.dev>
In-Reply-To: <608549@nixpkgs.nixlore.dev>
References: <608549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608549/commits/4a153b324db55e218b97663bc3c4b3282af28eca
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/spidermonkey/common.nix          | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 6b68a1b2df8e..c1cb4e47453b 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -27,6 +27,9 @@
   readline,
   zlib,
   libiconv,
+
+  # tests
+  testers,
 }:
 
 let
@@ -173,8 +176,13 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    tests.run = callPackage ./test.nix {
-      spidermonkey = finalAttrs.finalPackage;
+    tests = {
+      run = callPackage ./test.nix {
+        spidermonkey = finalAttrs.finalPackage;
+      };
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
     };
     updateScript = lib.getExe (callPackage ./update.nix { version = lib.versions.major finalAttrs.version; });
   };
@@ -190,5 +198,8 @@ stdenv.mkDerivation (finalAttrs: {
       bobby285271
     ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [
+      "mozjs-${lib.versions.major finalAttrs.version}"
+    ];
   };
 })
