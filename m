From: "Mateusz Kowalczyk" <fuuzetsu@fuuzetsu.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] freetype2: 0.1.1
Date: Fri, 23 May 2014 05:47:40 +0000
Message-ID: <2725.patch.ab59d64a5978@nixpkgs.nixlore.dev>
In-Reply-To: <2725@nixpkgs.nixlore.dev>
References: <2725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2725/commits/ab59d64a59781958157d741cf43c0cebb376db7f
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/freetype2/default.nix        | 14 ++++++++++++++
 pkgs/top-level/haskell-packages.nix                |  2 ++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/freetype2/default.nix

diff --git a/pkgs/development/libraries/haskell/freetype2/default.nix b/pkgs/development/libraries/haskell/freetype2/default.nix
new file mode 100644
index 000000000000..145ae4a2d792
--- /dev/null
+++ b/pkgs/development/libraries/haskell/freetype2/default.nix
@@ -0,0 +1,14 @@
+{ cabal }:
+
+cabal.mkDerivation (self: {
+  pname = "freetype2";
+  version = "0.1.1";
+  sha256 = "16ayyqvbl278z68ssfbv2nvbyxs7585zmnk2w53vlxvj0k9zj66s";
+  isLibrary = true;
+  isExecutable = true;
+  meta = {
+    description = "Haskell binding for FreeType 2 library";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 4432d2f53177..4d5bdd3d3d8e 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -784,6 +784,8 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
 
   gamma = callPackage ../development/libraries/haskell/gamma {};
 
+  freetype2 = callPackage ../development/libraries/haskell/freetype2 {};
+
   geniplate = callPackage ../development/libraries/haskell/geniplate {};
 
   gd = callPackage ../development/libraries/haskell/gd {
