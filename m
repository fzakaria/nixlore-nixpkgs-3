From: "ryan4729" <ryan4729@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libsForQt5.quazip: fix darwin build
Date: Sun, 12 May 2019 09:43:35 +0000
Message-ID: <61355.patch.b72d596ecf29@nixpkgs.nixlore.dev>
In-Reply-To: <61355@nixpkgs.nixlore.dev>
References: <61355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61355/commits/b72d596ecf29daf30dbed7fd24cdd0583d1eb5d6
X-GitHub-Login: ryan4729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/quazip/darwin.patch | 21 +++++++++++++++++++
 pkgs/development/libraries/quazip/default.nix | 12 ++++++-----
 2 files changed, 28 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/libraries/quazip/darwin.patch

diff --git a/pkgs/development/libraries/quazip/darwin.patch b/pkgs/development/libraries/quazip/darwin.patch
new file mode 100644
index 000000000000..4c44b213b5d6
--- /dev/null
+++ b/pkgs/development/libraries/quazip/darwin.patch
@@ -0,0 +1,21 @@
+diff --git a/quazip.pro b/quazip.pro
+index 86d4587..50e7464 100644
+--- a/quazip.pro
++++ b/quazip.pro
+@@ -1,3 +1,2 @@
+ TEMPLATE=subdirs
+-SUBDIRS=quazip qztest
+-qztest.depends = quazip
++SUBDIRS=quazip
+diff --git a/quazip/quazip.pro b/quazip/quazip.pro
+index eb68954..0bff551 100644
+--- a/quazip/quazip.pro
++++ b/quazip/quazip.pro
+@@ -106,3 +106,7 @@ symbian {
+         BLD_INF_RULES.prj_exports += "$$header $$exportheaders.path/$$basename(header)"
+     }
+ }
++
++macx {
++    LIBS += -lz
++}
diff --git a/pkgs/development/libraries/quazip/default.nix b/pkgs/development/libraries/quazip/default.nix
index b53335f45c34..212c6d98acf4 100644
--- a/pkgs/development/libraries/quazip/default.nix
+++ b/pkgs/development/libraries/quazip/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, stdenv, zlib, qtbase, qmake }:
+{ fetchFromGitHub, stdenv, zlib, qtbase, qmake, fixDarwinDylibNames }:
 
 stdenv.mkDerivation rec {
   pname = "quazip";
@@ -10,14 +10,16 @@ stdenv.mkDerivation rec {
     rev = version;
     sha256 = "1p6khy8fn9bwp14l6wd3sniwwm5v216l8xncfb7a6psjzvq5ypy6";
   };
+  patches = [ ./darwin.patch ];
 
   buildInputs = [ zlib qtbase ];
-  nativeBuildInputs = [ qmake ];
+  nativeBuildInputs = [ qmake ]
+    ++ stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames;
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Provides access to ZIP archives from Qt programs";
-    license = stdenv.lib.licenses.gpl2Plus;
+    license = licenses.gpl2Plus;
     homepage = https://stachenov.github.io/quazip/; # Migrated from http://quazip.sourceforge.net/
-    platforms = stdenv.lib.platforms.linux;
+    platforms = with platforms; linux ++ darwin;
   };
 }
