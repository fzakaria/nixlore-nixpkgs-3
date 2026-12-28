From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] spidermonkey_140: add pkgConfigModules and test
Date: Mon, 28 Dec 2026 15:59:33 +0000
Message-ID: <608549.patch.7d8e2efc8406@nixpkgs.nixlore.dev>
In-Reply-To: <608549@nixpkgs.nixlore.dev>
References: <608549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608549/commits/7d8e2efc84067efcb61ac9d23bd1c369a004d0d2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/spidermonkey/common.nix      | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 6b68a1b2df8e..146fbedcd925 100644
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
@@ -173,10 +176,17 @@ stdenv.mkDerivation (finalAttrs: {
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
-    updateScript = lib.getExe (callPackage ./update.nix { version = lib.versions.major finalAttrs.version; });
+    updateScript = lib.getExe (
+      callPackage ./update.nix { version = lib.versions.major finalAttrs.version; }
+    );
   };
 
   __structuredAttrs = true;
@@ -190,5 +200,8 @@ stdenv.mkDerivation (finalAttrs: {
       bobby285271
     ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [
+      "mozjs-${lib.versions.major finalAttrs.version}"
+    ];
   };
 })
