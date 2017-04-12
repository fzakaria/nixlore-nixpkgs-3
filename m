From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] ibtool: rename xib2nib
Date: Wed, 12 Apr 2017 08:10:26 +0000
Message-ID: <24838.patch.d697e5c8ee16@nixpkgs.nixlore.dev>
In-Reply-To: <24838@nixpkgs.nixlore.dev>
References: <24838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24838/commits/d697e5c8ee16c4a364aedf0d0ecde1fd9e4c9c9e
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ibtool/default.nix    | 22 --------------------
 pkgs/development/tools/ibtool/nsplist.nix    | 14 -------------
 pkgs/development/tools/ibtool/plist-cpp.nix  | 14 -------------
 pkgs/development/tools/xcbuild/toolchain.nix |  4 ++--
 pkgs/development/tools/xib2nib/default.nix   | 22 ++++++++++++++++++++
 pkgs/development/tools/xib2nib/nsplist.nix   | 14 +++++++++++++
 pkgs/development/tools/xib2nib/plist-cpp.nix | 14 +++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +-
 8 files changed, 53 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/development/tools/ibtool/default.nix
 delete mode 100644 pkgs/development/tools/ibtool/nsplist.nix
 delete mode 100644 pkgs/development/tools/ibtool/plist-cpp.nix
 create mode 100644 pkgs/development/tools/xib2nib/default.nix
 create mode 100644 pkgs/development/tools/xib2nib/nsplist.nix
 create mode 100644 pkgs/development/tools/xib2nib/plist-cpp.nix

diff --git a/pkgs/development/tools/ibtool/default.nix b/pkgs/development/tools/ibtool/default.nix
deleted file mode 100644
index bc4bf4bb9483..000000000000
--- a/pkgs/development/tools/ibtool/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ stdenv, callPackage, fetchFromGitHub, pugixml, boost }:
-
-let
-
-  NSPlist = callPackage ./nsplist.nix { };
-  PlistCpp = callPackage ./plist-cpp.nix { inherit NSPlist; };
-
-in
-
-stdenv.mkDerivation {
-  name = "xib2nib-730e177";
-
-  src = fetchFromGitHub {
-    owner = "matthewbauer";
-    repo = "xib2nib";
-    rev = "97c6a53aab83d919805efcae33cf80690e953d1e";
-    sha256 = "08442f4xg7racknj35nr56a4c62gvdgdw55pssbkn2qq0rfzziqq";
-  };
-
-  buildInputs = [ PlistCpp pugixml boost ];
-  makeFlags = [ "PREFIX=$(out)" ];
-}
diff --git a/pkgs/development/tools/ibtool/nsplist.nix b/pkgs/development/tools/ibtool/nsplist.nix
deleted file mode 100644
index 557cb5b3bd58..000000000000
--- a/pkgs/development/tools/ibtool/nsplist.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake }:
-
-stdenv.mkDerivation {
-  name = "nsplist-713decf";
-
-  src = fetchFromGitHub {
-    owner = "matthewbauer";
-    repo = "NSPlist";
-    rev = "713decf06c1ef6c39a707bc99eb45ac9925f2b8a";
-    sha256 = "0v4yfiwfd08hmh2ydgy6pnmlzjbd96k78dsla9pfd56ka89aw74r";
-  };
-
-  buildInputs = [ cmake ];
-}
diff --git a/pkgs/development/tools/ibtool/plist-cpp.nix b/pkgs/development/tools/ibtool/plist-cpp.nix
deleted file mode 100644
index 3e15489898d7..000000000000
--- a/pkgs/development/tools/ibtool/plist-cpp.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ stdenv, fetchFromGitHub, cmake, boost, NSPlist, pugixml }:
-
-stdenv.mkDerivation {
-  name = "plistcpp-11615d";
-
-  src = fetchFromGitHub {
-    owner = "matthewbauer";
-    repo = "PlistCpp";
-    rev = "11615deab3369356a182dabbf5bae30574967264";
-    sha256 = "10jn6bvm9vn6492zix2pd724v5h4lccmkqg3lxfw8r0qg3av0yzv";
-  };
-
-  buildInputs = [ cmake boost NSPlist pugixml ];
-}
diff --git a/pkgs/development/tools/xcbuild/toolchain.nix b/pkgs/development/tools/xcbuild/toolchain.nix
index cdf4a673cc5f..9e34360909f9 100644
--- a/pkgs/development/tools/xcbuild/toolchain.nix
+++ b/pkgs/development/tools/xcbuild/toolchain.nix
@@ -1,7 +1,7 @@
 {stdenv, writeText, toolchainName, xcbuild, fetchurl
 , llvm, cctools, gcc, bootstrap_cmds, binutils
 , yacc, flex, m4, unifdef, gperf, indent, ctags, makeWrapper
-, ibtool}:
+, xib2nib}:
 
 let
 
@@ -91,7 +91,7 @@ stdenv.mkDerivation {
     ln -s ${cctools}/bin/ranlib
     ln -s ${cctools}/bin/redo_prebinding
 
-    ln -s ${ibtool}/bin/ibtool
+    ln -s ${xib2nib}/bin/ibtool
   '' +
     # No point including the entire gcc closure if we don't already have it
     (if stdenv.cc.isClang then ''
diff --git a/pkgs/development/tools/xib2nib/default.nix b/pkgs/development/tools/xib2nib/default.nix
new file mode 100644
index 000000000000..bc4bf4bb9483
--- /dev/null
+++ b/pkgs/development/tools/xib2nib/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, callPackage, fetchFromGitHub, pugixml, boost }:
+
+let
+
+  NSPlist = callPackage ./nsplist.nix { };
+  PlistCpp = callPackage ./plist-cpp.nix { inherit NSPlist; };
+
+in
+
+stdenv.mkDerivation {
+  name = "xib2nib-730e177";
+
+  src = fetchFromGitHub {
+    owner = "matthewbauer";
+    repo = "xib2nib";
+    rev = "97c6a53aab83d919805efcae33cf80690e953d1e";
+    sha256 = "08442f4xg7racknj35nr56a4c62gvdgdw55pssbkn2qq0rfzziqq";
+  };
+
+  buildInputs = [ PlistCpp pugixml boost ];
+  makeFlags = [ "PREFIX=$(out)" ];
+}
diff --git a/pkgs/development/tools/xib2nib/nsplist.nix b/pkgs/development/tools/xib2nib/nsplist.nix
new file mode 100644
index 000000000000..557cb5b3bd58
--- /dev/null
+++ b/pkgs/development/tools/xib2nib/nsplist.nix
@@ -0,0 +1,14 @@
+{ stdenv, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation {
+  name = "nsplist-713decf";
+
+  src = fetchFromGitHub {
+    owner = "matthewbauer";
+    repo = "NSPlist";
+    rev = "713decf06c1ef6c39a707bc99eb45ac9925f2b8a";
+    sha256 = "0v4yfiwfd08hmh2ydgy6pnmlzjbd96k78dsla9pfd56ka89aw74r";
+  };
+
+  buildInputs = [ cmake ];
+}
diff --git a/pkgs/development/tools/xib2nib/plist-cpp.nix b/pkgs/development/tools/xib2nib/plist-cpp.nix
new file mode 100644
index 000000000000..3e15489898d7
--- /dev/null
+++ b/pkgs/development/tools/xib2nib/plist-cpp.nix
@@ -0,0 +1,14 @@
+{ stdenv, fetchFromGitHub, cmake, boost, NSPlist, pugixml }:
+
+stdenv.mkDerivation {
+  name = "plistcpp-11615d";
+
+  src = fetchFromGitHub {
+    owner = "matthewbauer";
+    repo = "PlistCpp";
+    rev = "11615deab3369356a182dabbf5bae30574967264";
+    sha256 = "10jn6bvm9vn6492zix2pd724v5h4lccmkqg3lxfw8r0qg3av0yzv";
+  };
+
+  buildInputs = [ cmake boost NSPlist pugixml ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95b50aa463f6..e7500292dcf4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18410,5 +18410,5 @@ with pkgs;
 
   messenger-for-desktop = callPackage ../applications/networking/instant-messengers/messenger-for-desktop {};
 
-  ibtool = callPackage ../development/tools/ibtool {};
+  xib2nib = callPackage ../development/tools/xib2nib {};
 }
