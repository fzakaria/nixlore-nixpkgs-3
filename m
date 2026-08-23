From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] buildEnv: extend tests, rename confusing test
Date: Sun, 23 Aug 2026 12:55:29 +0000
Message-ID: <555734.patch.4fa4c072dde4@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734/commits/4fa4c072dde47e403f7fadf99cb383f315ff6c8d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260823125529.XDFiMPmVJLgOMbAgT4NRIl7124Wskfl2h9SSDPjWUJE@z>

---
 pkgs/test/buildenv.nix | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
index f47abe246446..bbb5e870d919 100644
--- a/pkgs/test/buildenv.nix
+++ b/pkgs/test/buildenv.nix
@@ -317,7 +317,7 @@ let
   # which requires __structuredAttrs = true.
   # buildEnv explicitly forces __structuredAttrs = true.
   tests-structuredAttrs = {
-    testStructuredAttrsExplicitlyFalse = {
+    testStructuredAttrsExplicitlyTrue = {
       expr =
         (buildEnv {
           name = "test-env";
@@ -337,6 +337,27 @@ let
     };
   };
 
+  tests-strictDeps = {
+    testStrictDepsExplicitlyTrue = {
+      expr =
+        (buildEnv {
+          name = "test-env";
+          paths = [ ];
+        }).strictDeps;
+      expected = true;
+    };
+
+    testStrictDepsCantBeOverriddenViaDerivationArgs = {
+      expr =
+        (buildEnv {
+          name = "test-env";
+          paths = [ ];
+          derivationArgs.strictDeps = false;
+        }).strictDeps;
+      expected = true;
+    };
+  };
+
   tests =
     tests-name
     // tests-passthru-paths
@@ -344,11 +365,13 @@ let
     // tests-overrideAttrs
     // tests-passthru-merging
     // tests-derivationArgs
-    // tests-structuredAttrs;
+    // tests-structuredAttrs
+    // tests-strictDeps;
 in
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
+  strictDeps = true;
   name = "test-buildenv";
   passthru = {
     inherit tests buildTests;
