From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpinyin: move to libraries
Date: Fri, 15 Apr 2016 01:24:29 +0000
Message-ID: <14713.patch.c6ec758fe377@nixpkgs.nixlore.dev>
In-Reply-To: <14713@nixpkgs.nixlore.dev>
References: <14713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14713/commits/c6ec758fe377700eb9fc96761b4199a5c44f6521
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libpinyin/default.nix           | 19 +++++++++++++++++++
 pkgs/tools/inputmethods/libpinyin/default.nix | 19 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 20 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/development/libraries/libpinyin/default.nix
 delete mode 100644 pkgs/tools/inputmethods/libpinyin/default.nix

diff --git a/pkgs/development/libraries/libpinyin/default.nix b/pkgs/development/libraries/libpinyin/default.nix
new file mode 100644
index 000000000000..bda5143208ec
--- /dev/null
+++ b/pkgs/development/libraries/libpinyin/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchurl, glib, db, pkgconfig }:
+
+stdenv.mkDerivation {
+  name = "libpinyin-1.3.0";
+
+  meta = with stdenv.lib; {
+    description = "Library for intelligent sentence-based Chinese pinyin input method";
+    homepage    = https://sourceforge.net/projects/libpinyin;
+    license     = licenses.gpl2;
+    platforms   = platforms.linux;
+  };
+
+  buildInputs = [ glib db pkgconfig ];
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/libpinyin/libpinyin/libpinyin-1.3.0.tar.gz";
+    sha256 = "e105c443b01cd67b9db2a5236435d5441cf514b997b891215fa65f16030cf1f2";
+  };
+}
diff --git a/pkgs/tools/inputmethods/libpinyin/default.nix b/pkgs/tools/inputmethods/libpinyin/default.nix
deleted file mode 100644
index 5a661f93a9f7..000000000000
--- a/pkgs/tools/inputmethods/libpinyin/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ stdenv, fetchurl, glib, db, pkgconfig }:
-
-stdenv.mkDerivation {
-  name = "libpinyin-1.3.0";
-
-  meta = with stdenv.lib; {
-    description = "Library for intelligent sentence-based Chinese pinyin input method";
-    homepace    = https://sourceforge.net/projects/libpinyin;
-    license     = licenses.gpl2;
-    platforms   = platforms.linux;
-  };
-
-  buildInputs = [ glib db pkgconfig ];
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/libpinyin/libpinyin/libpinyin-1.3.0.tar.gz";
-    sha256 = "e105c443b01cd67b9db2a5236435d5441cf514b997b891215fa65f16030cf1f2";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb8f6c2aa0a2..18679b2f1f76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1045,7 +1045,7 @@ in
 
   anthy = callPackage ../tools/inputmethods/anthy { };
 
-  libpinyin = callPackage ../tools/inputmethods/libpinyin { };
+  libpinyin = callPackage ../development/libraries/libpinyin { };
 
   ibus-libpinyin = callPackage ../tools/inputmethods/ibus-engines/ibus-libpinyin { };
 
