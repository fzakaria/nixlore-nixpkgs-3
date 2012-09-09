From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] haskell-diagrams-cairo: New package, v0.5.0.2.
Date: Sun, 09 Sep 2012 05:27:43 +0000
Message-ID: <126.patch.0e8d11904f4c@nixpkgs.nixlore.dev>
In-Reply-To: <126@nixpkgs.nixlore.dev>
References: <126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126/commits/0e8d11904f4ce9781f0870164fa51d4bb6b0fe5a
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../haskell/diagrams-cairo/default.nix         | 18 ++++++++++++++++++
 pkgs/top-level/haskell-packages.nix            |  5 +++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/diagrams-cairo/default.nix

diff --git a/pkgs/development/libraries/haskell/diagrams-cairo/default.nix b/pkgs/development/libraries/haskell/diagrams-cairo/default.nix
new file mode 100644
index 000000000000..e0e18597d730
--- /dev/null
+++ b/pkgs/development/libraries/haskell/diagrams-cairo/default.nix
@@ -0,0 +1,18 @@
+{ cabal, cairo, cmdargs, diagramsCore, diagramsLib, filepath, gtk
+, mtl, split
+}:
+
+cabal.mkDerivation (self: {
+  pname = "diagrams-cairo";
+  version = "0.5.0.2";
+  sha256 = "1wwk65c2cx7rkhmai5spms791fjhl3snwhj0w9399q8pgj6g4lj8";
+  buildDepends = [
+    cairo cmdargs diagramsCore diagramsLib filepath gtk mtl split
+  ];
+  meta = {
+    homepage = "http://projects.haskell.org/diagrams";
+    description = "Cairo backend for diagrams drawing EDSL";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index e98cf7415eab..922b2a61bdf7 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -627,6 +627,11 @@ let result = let callPackage = x : y : modifyPrio (newScope result.final x y);
 
   derp = callPackage ../development/libraries/haskell/derp {};
 
+  diagramsCairo = callPackage ../development/libraries/haskell/diagrams-cairo {
+    split = self.split_0_1_4_3;
+    cmdargs = self.cmdargs_0_9_7;
+  };
+
   diagramsCore = callPackage ../development/libraries/haskell/diagrams-core {};
 
   diagramsLib = callPackage ../development/libraries/haskell/diagrams-lib {};
