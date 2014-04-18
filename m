From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskell: new expression cabal-bounds
Date: Fri, 18 Apr 2014 13:49:56 +0000
Message-ID: <2311.patch.3685bf378fb6@nixpkgs.nixlore.dev>
In-Reply-To: <2311@nixpkgs.nixlore.dev>
References: <2311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2311/commits/3685bf378fb64d98a64c8fbf7fc9904ed2e98a83
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/haskell/cabal-bounds/default.nix    | 23 +++++++++++++++++++
 pkgs/top-level/haskell-packages.nix           |  4 ++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/haskell/cabal-bounds/default.nix

diff --git a/pkgs/development/tools/haskell/cabal-bounds/default.nix b/pkgs/development/tools/haskell/cabal-bounds/default.nix
new file mode 100644
index 000000000000..4cd6adf5ab94
--- /dev/null
+++ b/pkgs/development/tools/haskell/cabal-bounds/default.nix
@@ -0,0 +1,23 @@
+{ cabal, Cabal, cmdargs, either, filepath, lens, strict, tasty
+, tastyGolden, transformers, unorderedContainers
+}:
+
+cabal.mkDerivation (self: {
+  pname = "cabal-bounds";
+  version = "0.4.1";
+  sha256 = "09l9ii26li178sw0rm49w4dhfkf46g4sjjdy4frmc74isvnzkpwj";
+  isLibrary = true;
+  isExecutable = true;
+  buildDepends = [
+    Cabal cmdargs either lens strict transformers unorderedContainers
+  ];
+  testDepends = [ filepath tasty tastyGolden ];
+  doCheck = false;
+  jailbreak = true;
+
+  meta = {
+    description = "A command line program for managing the bounds/versions of the dependencies in a cabal file";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 02e6472479d8..3eec6e54b098 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -3066,6 +3066,10 @@ let result = let callPackage = x : y : modifyPrio (newScope result.finalReturn x
 
   cabalDelete = callPackage ../development/tools/haskell/cabal-delete {};
 
+  cabalBounds = callPackage ../development/tools/haskell/cabal-bounds {
+    Cabal = self.Cabal_1_18_1_3;
+  };
+
   cabalDev = callPackage ../development/tools/haskell/cabal-dev {};
 
   cabalMeta = callPackage ../development/tools/haskell/cabal-meta {};
