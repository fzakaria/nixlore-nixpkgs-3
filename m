From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] xib2nib: move nsplist, plistcpp to own folder
Date: Wed, 12 Apr 2017 08:10:27 +0000
Message-ID: <24838.patch.1781ec934f5a@nixpkgs.nixlore.dev>
In-Reply-To: <24838@nixpkgs.nixlore.dev>
References: <24838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24838/commits/1781ec934f5a815d13b768a77a4bde8798db26d3
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These libraries could be used by other packages so list them in
all-packages.nix as well.
---
 pkgs/development/libraries/NSPlist/default.nix  | 14 ++++++++++++++
 pkgs/development/libraries/PlistCpp/default.nix | 14 ++++++++++++++
 pkgs/development/tools/xib2nib/default.nix      |  9 +--------
 pkgs/development/tools/xib2nib/nsplist.nix      | 14 --------------
 pkgs/development/tools/xib2nib/plist-cpp.nix    | 14 --------------
 pkgs/top-level/all-packages.nix                 |  5 +++++
 6 files changed, 34 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/development/libraries/NSPlist/default.nix
 create mode 100644 pkgs/development/libraries/PlistCpp/default.nix
 delete mode 100644 pkgs/development/tools/xib2nib/nsplist.nix
 delete mode 100644 pkgs/development/tools/xib2nib/plist-cpp.nix

diff --git a/pkgs/development/libraries/NSPlist/default.nix b/pkgs/development/libraries/NSPlist/default.nix
new file mode 100644
index 000000000000..c06d98876de8
--- /dev/null
+++ b/pkgs/development/libraries/NSPlist/default.nix
@@ -0,0 +1,14 @@
+{ stdenv, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation {
+  name = "NSPlist-713decf";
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
diff --git a/pkgs/development/libraries/PlistCpp/default.nix b/pkgs/development/libraries/PlistCpp/default.nix
new file mode 100644
index 000000000000..511915be39f5
--- /dev/null
+++ b/pkgs/development/libraries/PlistCpp/default.nix
@@ -0,0 +1,14 @@
+{ stdenv, fetchFromGitHub, cmake, boost, NSPlist, pugixml }:
+
+stdenv.mkDerivation {
+  name = "PlistCpp-11615d";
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
diff --git a/pkgs/development/tools/xib2nib/default.nix b/pkgs/development/tools/xib2nib/default.nix
index bc4bf4bb9483..5f516ee97cbe 100644
--- a/pkgs/development/tools/xib2nib/default.nix
+++ b/pkgs/development/tools/xib2nib/default.nix
@@ -1,11 +1,4 @@
-{ stdenv, callPackage, fetchFromGitHub, pugixml, boost }:
-
-let
-
-  NSPlist = callPackage ./nsplist.nix { };
-  PlistCpp = callPackage ./plist-cpp.nix { inherit NSPlist; };
-
-in
+{ stdenv, callPackage, fetchFromGitHub, pugixml, boost, PlistCpp }:
 
 stdenv.mkDerivation {
   name = "xib2nib-730e177";
diff --git a/pkgs/development/tools/xib2nib/nsplist.nix b/pkgs/development/tools/xib2nib/nsplist.nix
deleted file mode 100644
index 557cb5b3bd58..000000000000
--- a/pkgs/development/tools/xib2nib/nsplist.nix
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
diff --git a/pkgs/development/tools/xib2nib/plist-cpp.nix b/pkgs/development/tools/xib2nib/plist-cpp.nix
deleted file mode 100644
index 3e15489898d7..000000000000
--- a/pkgs/development/tools/xib2nib/plist-cpp.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7500292dcf4..b981dd492d5b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18410,5 +18410,10 @@ with pkgs;
 
   messenger-for-desktop = callPackage ../applications/networking/instant-messengers/messenger-for-desktop {};
 
+  NSPlist = callPackage ../development/libraries/NSPlist {};
+
+  PlistCpp = callPackage ../development/libraries/PlistCpp {};
+
   xib2nib = callPackage ../development/tools/xib2nib {};
+
 }
