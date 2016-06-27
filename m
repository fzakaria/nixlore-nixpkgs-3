From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: remove unused os-specific stuff
Date: Mon, 27 Jun 2016 17:25:08 +0000
Message-ID: <16555.patch.05429a515410@nixpkgs.nixlore.dev>
In-Reply-To: <16555@nixpkgs.nixlore.dev>
References: <16555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16555/commits/05429a51541002fc3a269a884ef75f94c613022d
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/install_name_tool/default.nix      | 29 -------------------
 .../darwin/native-x11-and-opengl/default.nix  | 16 ----------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 47 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/install_name_tool/default.nix
 delete mode 100644 pkgs/os-specific/darwin/native-x11-and-opengl/default.nix

diff --git a/pkgs/os-specific/darwin/install_name_tool/default.nix b/pkgs/os-specific/darwin/install_name_tool/default.nix
deleted file mode 100644
index 581eb31cc71c..000000000000
--- a/pkgs/os-specific/darwin/install_name_tool/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv }:
-
-assert stdenv.isDarwin;
-
-stdenv.mkDerivation {
-  name = "install_name_tool";
-  src = "/usr/bin/install_name_tool";
-
-  unpackPhase = "true";
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p "$out"/bin
-    ln -s "$src" "$out"/bin
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Change dynamic shared library install names";
-    homepage    = https://developer.apple.com/library/mac/documentation/Darwin/Reference/Manpages/man1/install_name_tool.1.html;
-    maintainers = with maintainers; [ lovek323 ];
-    platforms   = platforms.darwin;
-
-    longDescription = ''
-      Install_name_tool changes the dynamic shared library install names and or
-      adds, changes or deletes the rpaths recorded in a Mach-O binary.
-    '';
-  };
-}
-
diff --git a/pkgs/os-specific/darwin/native-x11-and-opengl/default.nix b/pkgs/os-specific/darwin/native-x11-and-opengl/default.nix
deleted file mode 100644
index 3844912f6ba3..000000000000
--- a/pkgs/os-specific/darwin/native-x11-and-opengl/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ stdenv, writeScript }:
-
-assert stdenv.isDarwin;
-
-stdenv.mkDerivation rec {
-  name = "darwin-native-x11-and-opengl";
-
-  builder = writeScript "${name}-builder.sh" ''
-    /bin/mkdir -p $out
-    /bin/mkdir $out/lib
-    /bin/ln -sv /usr/X11/lib/{*.dylib,X11,xorg} $out/lib
-    /bin/mkdir $out/lib/pkgconfig
-    /bin/ln -sv /usr/X11/lib/pkgconfig/{x*.pc,gl*.pc} $out/lib/pkgconfig
-    /bin/ln -sv /usr/X11/{bin,include,share} $out/
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98da5f419933..65fa823ba19b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -489,8 +489,6 @@ in
 
   reattach-to-user-namespace = callPackage ../os-specific/darwin/reattach-to-user-namespace {};
 
-  install_name_tool = callPackage ../os-specific/darwin/install_name_tool { };
-
   xcodeenv = callPackage ../development/mobile/xcodeenv { };
 
   titaniumenv = callPackage ../development/mobile/titaniumenv {
