From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] haskell-lamdu: new expression
Date: Mon, 14 Jul 2014 10:51:34 +0000
Message-ID: <3270.patch.06c7250b75fe@nixpkgs.nixlore.dev>
In-Reply-To: <3270@nixpkgs.nixlore.dev>
References: <3270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3270/commits/06c7250b75fef64633bfa12e937f5e98391451ed
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/lamdu/default.nix | 28 +++++++++++++++++++++
 pkgs/top-level/haskell-packages.nix         |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/applications/editors/lamdu/default.nix

diff --git a/pkgs/applications/editors/lamdu/default.nix b/pkgs/applications/editors/lamdu/default.nix
new file mode 100644
index 000000000000..a07e704e60d3
--- /dev/null
+++ b/pkgs/applications/editors/lamdu/default.nix
@@ -0,0 +1,28 @@
+{ cabal, aeson, binary, cryptohash, deepseq, derive, either
+, fetchgit, filepath, GLFWB, graphicsDrawingcombinators, hashable
+, lens, List, OpenGL, random, safe, sophia, split, StateVar, time
+, TraceUtils, transformers, TypeCompose, utf8String
+}:
+
+cabal.mkDerivation (self: {
+  pname = "lamdu";
+  version = "0.1";
+  src = fetchgit {
+    url = "https://github.com/Peaker/lamdu";
+    sha256 = "cee7587577a820fe8f1b02e9becf0c0465391d8f5ed260db0bbcb812fb9dfbfa";
+    rev = "495f6339a587cd40f3b89630ac8a708a057eb3ae";
+  };
+  isLibrary = true;
+  isExecutable = true;
+  buildDepends = [
+    aeson binary cryptohash deepseq derive either filepath GLFWB
+    graphicsDrawingcombinators hashable lens List OpenGL random safe
+    sophia split StateVar time TraceUtils transformers TypeCompose
+    utf8String
+  ];
+  meta = {
+    description = "A next generation IDE";
+    license = "GPL";
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index a30d824083c6..a719bd9c8149 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -1369,6 +1369,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   lambdacubeEngine = callPackage ../development/libraries/haskell/lambdacube-engine {};
 
+  lamdu = callPackage ../applications/editors/lamdu {};
+
   largeword = callPackage ../development/libraries/haskell/largeword {};
 
   lazysmallcheck = callPackage ../development/libraries/haskell/lazysmallcheck {};
