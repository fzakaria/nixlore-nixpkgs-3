From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] haskell-FTGL: new expression
Date: Mon, 14 Jul 2014 10:51:30 +0000
Message-ID: <3270.patch.2560f4c9dadb@nixpkgs.nixlore.dev>
In-Reply-To: <3270@nixpkgs.nixlore.dev>
References: <3270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3270/commits/2560f4c9dadb7133904f8cc07744da15d7b8fc60
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/haskell/FTGL/default.nix | 14 ++++++++++++++
 pkgs/top-level/haskell-packages.nix                |  2 ++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/FTGL/default.nix

diff --git a/pkgs/development/libraries/haskell/FTGL/default.nix b/pkgs/development/libraries/haskell/FTGL/default.nix
new file mode 100644
index 000000000000..9c75e0e841ad
--- /dev/null
+++ b/pkgs/development/libraries/haskell/FTGL/default.nix
@@ -0,0 +1,14 @@
+{ cabal, ftgl, OpenGL }:
+
+cabal.mkDerivation (self: {
+  pname = "FTGL";
+  version = "1.333";
+  sha256 = "180ahmhb06sfafmf8wfk7k6l49bcfycqkbrfny4hvcgcjg56ba1n";
+  buildDepends = [ OpenGL ];
+  extraLibraries = [ ftgl ];
+  meta = {
+    description = "Portable TrueType font rendering for OpenGL using the Freetype2 library";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 9ac8c9b93210..8e3f6950541b 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -755,6 +755,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   fmlist = callPackage ../development/libraries/haskell/fmlist {};
 
+  FTGL = callPackage ../development/libraries/haskell/FTGL {};
+
   ftphs = callPackage ../development/libraries/haskell/ftphs {};
 
   extensibleEffects = callPackage ../development/libraries/haskell/extensible-effects {};
