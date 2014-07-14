From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] haskell-graphics-drawingcombinators: new package
Date: Mon, 14 Jul 2014 10:51:31 +0000
Message-ID: <3270.patch.416e5dd9c688@nixpkgs.nixlore.dev>
In-Reply-To: <3270@nixpkgs.nixlore.dev>
References: <3270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3270/commits/416e5dd9c688e05394ea9d11ffc077bda10511c5
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics-drawingcombinators/default.nix      | 16 ++++++++++++++++
 pkgs/top-level/haskell-packages.nix              |  2 ++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/graphics-drawingcombinators/default.nix

diff --git a/pkgs/development/libraries/haskell/graphics-drawingcombinators/default.nix b/pkgs/development/libraries/haskell/graphics-drawingcombinators/default.nix
new file mode 100644
index 000000000000..784b478f1e87
--- /dev/null
+++ b/pkgs/development/libraries/haskell/graphics-drawingcombinators/default.nix
@@ -0,0 +1,16 @@
+{ cabal, bitmap, FTGL, OpenGL, stbImage }:
+
+cabal.mkDerivation (self: {
+  pname = "graphics-drawingcombinators";
+  version = "1.5";
+  sha256 = "064g5zcdm0xpczyf8xwx0q0yr6jrd54461qpfxbvsh90lq0pa051";
+  isLibrary = true;
+  isExecutable = true;
+  buildDepends = [ bitmap FTGL OpenGL stbImage ];
+  meta = {
+    homepage = "http://github.com/luqui/graphics-drawingcombinators";
+    description = "A functional interface to 2D drawing in OpenGL";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 8e3f6950541b..0ae4459c1129 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -961,6 +961,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   gtkTraymanager = callPackage ../development/libraries/haskell/gtk-traymanager {};
 
+  graphicsDrawingcombinators = callPackage ../development/libraries/haskell/graphics-drawingcombinators { };
+
   graphviz = callPackage ../development/libraries/haskell/graphviz {};
 
   graphSCC = callPackage ../development/libraries/haskell/graphscc {};
