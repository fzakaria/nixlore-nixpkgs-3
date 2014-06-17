From: "Mathijs Kwik" <mathijs@bluescreen303.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] agda-stdlib: upgrade to 0.8 (they keep changing the version scheme)
Date: Tue, 17 Jun 2014 06:29:27 +0000
Message-ID: <2992.patch.3fd519822f02@nixpkgs.nixlore.dev>
In-Reply-To: <2992@nixpkgs.nixlore.dev>
References: <2992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2992/commits/3fd519822f0247b199afb1fdc850ac345e151f0a
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conflicts:
	pkgs/development/compilers/agda/stdlib-0.8.nix
	pkgs/top-level/haskell-packages.nix
---
 .../development/compilers/agda/stdlib-0.8.nix | 32 +++++++++++++++++++
 .../compilers/agda/stdlib-2.4.0.nix           | 32 -------------------
 pkgs/top-level/haskell-packages.nix           |  2 +-
 3 files changed, 33 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/compilers/agda/stdlib-0.8.nix
 delete mode 100644 pkgs/development/compilers/agda/stdlib-2.4.0.nix

diff --git a/pkgs/development/compilers/agda/stdlib-0.8.nix b/pkgs/development/compilers/agda/stdlib-0.8.nix
new file mode 100644
index 000000000000..d3b848d73b51
--- /dev/null
+++ b/pkgs/development/compilers/agda/stdlib-0.8.nix
@@ -0,0 +1,32 @@
+{ cabal, fetchurl, filemanip, Agda }:
+
+cabal.mkDerivation (self: rec {
+  pname = "Agda-stdlib";
+  version = "0.8";
+
+  src = fetchurl {
+    url = "https://github.com/agda/agda-stdlib/archive/v${version}.tar.gz";
+    sha256 = "03gdcy2gar46qlmd6w91y05cm1x304ig6bda90ryww9qn05kif78";
+  };
+
+  buildDepends = [ filemanip Agda ];
+  jailbreak = true;             # otherwise, it complains about base
+
+  preConfigure = "cd ffi";
+
+  postInstall = ''
+      mkdir -p $out/share
+      cd ..
+      runhaskell GenerateEverything
+      agda -i . -i src Everything.agda
+      cp -pR src $out/share/agda
+  '';
+
+  meta = {
+    homepage = "http://wiki.portal.chalmers.se/agda/pmwiki.php?n=Libraries.StandardLibrary";
+    description = "A standard library for use with the Agda compiler.";
+    license = "unknown";
+    platforms = self.ghc.meta.platforms;
+    maintainers = [ self.stdenv.lib.maintainers.jwiegley ];
+  };
+})
\ No newline at end of file
diff --git a/pkgs/development/compilers/agda/stdlib-2.4.0.nix b/pkgs/development/compilers/agda/stdlib-2.4.0.nix
deleted file mode 100644
index faa55d379b1d..000000000000
--- a/pkgs/development/compilers/agda/stdlib-2.4.0.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ cabal, fetchurl, filemanip, Agda }:
-
-cabal.mkDerivation (self: {
-  pname = "Agda-lib-ffi";
-  version = "2.4.0";
-
-  src = fetchurl {
-    url = "https://github.com/agda/agda-stdlib/archive/v2.4.0.tar.gz";
-    sha256 = "1rz0jrkm1b8d8aj9hbj3yl2k219c57r0cizfx98qqf1b9mwixzbf";
-  };
-
-  buildDepends = [ filemanip Agda ];
-  jailbreak = true;             # otherwise, it complains about base
-
-  preConfigure = "cd ffi";
-
-  postInstall = ''
-      mkdir -p $out/share
-      cd ..
-      runhaskell GenerateEverything
-      ${Agda}/bin/agda -i . -i src Everything.agda
-      cp -pR src $out/share/agda
-  '';
-
-  meta = {
-    homepage = "http://wiki.portal.chalmers.se/agda/pmwiki.php?n=Libraries.StandardLibrary";
-    description = "A standard library for use with the Agda compiler.";
-    license = "unknown";
-    platforms = self.ghc.meta.platforms;
-    maintainers = [ self.stdenv.lib.maintainers.jwiegley ];
-  };
-})
\ No newline at end of file
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index f2334b9e6a8a..e07d3396f825 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -2607,7 +2607,7 @@ self : let callPackage = x : y : modifyPrio (newScope self x y); in
   AgdaStdlib_0_7 = callPackage ../development/compilers/agda/stdlib-0.7.nix {
     Agda = self.Agda_2_3_2_2;
   };
-  AgdaStdlib_2_4_0 = callPackage ../development/compilers/agda/stdlib-2.4.0.nix {
+  AgdaStdlib_0_8 = callPackage ../development/compilers/agda/stdlib-0.8.nix {
     Agda = self.Agda_2_4_0_1;
   };
   AgdaStdlib = self.AgdaStdlib_0_7;
