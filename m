From: "Okina Matara" <okinan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Conforming to standards, deleted unneeded dependencies, compiles correctly.
Date: Fri, 05 Jan 2018 11:09:35 +0000
Message-ID: <33457.patch.3ba51f9d240c@nixpkgs.nixlore.dev>
In-Reply-To: <33457@nixpkgs.nixlore.dev>
References: <33457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33457/commits/3ba51f9d240c11453db3e5e4d1d7891c026bba81
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../tools/go-runewidth/default.nix            | 20 ------------------
 pkgs/development/tools/pflag/default.nix      | 20 ------------------
 pkgs/tools/misc/tewisay/default.nix           | 21 ++++++++++++-------
 pkgs/tools/misc/tewisay/deps.nix              | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ----
 6 files changed, 35 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/development/tools/go-runewidth/default.nix
 delete mode 100644 pkgs/development/tools/pflag/default.nix
 create mode 100644 pkgs/tools/misc/tewisay/deps.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 13e66a55b914..f4083304af75 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -116,6 +116,7 @@
   chaoflow = "Florian Friesdorf <flo@chaoflow.net>";
   chattered = "Phil Scott <me@philscotted.com>";
   ChengCat = "Yucheng Zhang <yu@cheng.cat>";
+  Chiiruno = "Okina Matara <okinan@protonmail.com>";
   choochootrain = "Hurshal Patel <hurshal@imap.cc>";
   chpatrick = "Patrick Chilton <chpatrick@gmail.com>";
   chreekat = "Bryan Richter <b@chreekat.net>";
diff --git a/pkgs/development/tools/go-runewidth/default.nix b/pkgs/development/tools/go-runewidth/default.nix
deleted file mode 100644
index 358f5d1e7adb..000000000000
--- a/pkgs/development/tools/go-runewidth/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ stdenv, buildGoPackage, fetchgit }:
-
-buildGoPackage rec {
-  name = "go-runewidth-${version}";
-  version = "0.0.2+97311d9";
-  goPackagePath = "github.com/mattn/go-runewidth.git";
-
-  src = fetchgit {
-    url = https://github.com/mattn/go-runewidth.git;
-    rev = "97311d9f7767e3d6f422ea06661bc2c7a19e8a5d";
-    sha256 = "0dxlrzn570xl7gb11hjy1v4p3gw3r41yvqhrffgw95ha3q9p50cg";
-  };
-
-  meta = {
-    description = "Provides functions to get fixed width of the character or string";
-    homepage = https://github.com/mattn/go-runewidth;
-    platforms = stdenv.lib.platforms.all;
-    maintainers = [ stdenv.lib.maintainers.rob ];
-  };
-}
diff --git a/pkgs/development/tools/pflag/default.nix b/pkgs/development/tools/pflag/default.nix
deleted file mode 100644
index 78461c244439..000000000000
--- a/pkgs/development/tools/pflag/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ stdenv, buildGoPackage, fetchgit }:
-
-buildGoPackage rec {
-  name = "pflag-${version}";
-  version = "0.0.1+45c278a";
-  goPackagePath = "github.com/ogier/pflag.git";
-
-  src = fetchgit {
-    url = "https://github.com/ogier/pflag.git";
-    rev = "45c278ab3607870051a2ea9040bb85fcb8557481";
-    sha256 = "0620v75wppfd84d95n312wpngcb73cph4q3ivs1h0waljfnsrd5l";
-  };
-
-  meta = {
-    description = "Drop-in replacement for Go's flag package, implementing POSIX/GNU-style --flags";
-    homepage = https://github.com/ogier/pflag;
-    platforms = stdenv.lib.platforms.all;
-    maintainers = [ stdenv.lib.maintainers.rob ];
-  };
-}
diff --git a/pkgs/tools/misc/tewisay/default.nix b/pkgs/tools/misc/tewisay/default.nix
index c43984003d71..628f2074350c 100644
--- a/pkgs/tools/misc/tewisay/default.nix
+++ b/pkgs/tools/misc/tewisay/default.nix
@@ -1,20 +1,25 @@
-{ stdenv, buildGoPackage, fetchgit, asciidoc, go-runewidth, pflag }:
+{ stdenv, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:
 
 buildGoPackage rec {
-  name = "tewisay-${version}";
-  version = "0.65+e3fc387";
-  goPackagePath = "github.com/neeee/tewisay";
+  name = "tewisay-unstable-${version}";
+  version = "2017-04-14";
+  rev = "e3fc38737cedb79d93b8cee07207c6c86db4e488";
+
+  goPackagePath = "github.com/lucy/tewisay";
 
   src = fetchgit {
-    url = https://github.com/lucy/tewisay.git;
-    rev = "e3fc38737cedb79d93b8cee07207c6c86db4e488";
+    inherit rev;
+    url = "https://github.com/lucy/tewisay.git";
     sha256 = "1na3xi4z90v8qydcvd3454ia9jg7qhinciy6kvgyz61q837cw5dk";
   };
 
+  goDeps = ./deps.nix;
+
   meta = {
-    description = "Cowsay replacement with unicode and partial ansi escape support";
     homepage = https://github.com/lucy/tewisay;
+    description = "Cowsay replacement with unicode and partial ansi escape support";
+    license = stdenv.lib.licenses.cc0;
+    maintainers = [ stdenv.lib.maintainers.chiiruno ];
     platforms = stdenv.lib.platforms.all;
-    maintainers = [ stdenv.lib.maintainers.rob ];
   };
 }
diff --git a/pkgs/tools/misc/tewisay/deps.nix b/pkgs/tools/misc/tewisay/deps.nix
new file mode 100644
index 000000000000..b6b1356dcf80
--- /dev/null
+++ b/pkgs/tools/misc/tewisay/deps.nix
@@ -0,0 +1,21 @@
+# This file was generated by https://github.com/kamilchm/go2nix v1.2.1
+[
+  {
+    goPackagePath = "github.com/mattn/go-runewidth";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-runewidth";
+      rev = "97311d9f7767e3d6f422ea06661bc2c7a19e8a5d";
+      sha256 = "0dxlrzn570xl7gb11hjy1v4p3gw3r41yvqhrffgw95ha3q9p50cg";
+    };
+  }
+  {
+    goPackagePath = "github.com/ogier/pflag";
+    fetch = {
+      type = "git";
+      url = "https://github.com/ogier/pflag";
+      rev = "45c278ab3607870051a2ea9040bb85fcb8557481";
+      sha256 = "0620v75wppfd84d95n312wpngcb73cph4q3ivs1h0waljfnsrd5l";
+    };
+  }
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6757ed1045a..97d52cef6948 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2412,8 +2412,6 @@ with pkgs;
 
   go-mtpfs = callPackage ../tools/filesystems/go-mtpfs { };
 
-  go-runewidth = callPackage ../development/tools/go-runewidth { };
-
   go-sct = callPackage ../tools/X11/go-sct { };
 
   # rename to upower-notify?
@@ -4026,8 +4024,6 @@ with pkgs;
 
   pfstools = callPackage ../tools/graphics/pfstools { };
 
-  pflag = callPackage ../development/tools/pflag { };
-
   philter = callPackage ../tools/networking/philter { };
 
   pinentry = pinentry_ncurses.override {
