From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlitebrowser: fix build
Date: Wed, 04 Jul 2018 21:54:25 +0000
Message-ID: <43047.patch.4f15883ada69@nixpkgs.nixlore.dev>
In-Reply-To: <43047@nixpkgs.nixlore.dev>
References: <43047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43047/commits/4f15883ada699e51b35cf9f0cc24373dc52974e3
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch slightly cleans up the `sqlitebrowser` derivation and
switches from a cmake-based build to a qmake build using
`qmakeConfigurePhase` and the corresponding hook.

QMake is far more suitable for QT-based builds (and suggested e.g. here
https://github.com/NixOS/nixpkgs/issues/42320#issuecomment-401791602),
furthermore the CMake build suffers from issues like missing commands
including `qt5_use_modules`.

Fixes #42320
See https://hydra.nixos.org/build/76952038
---
 .../tools/database/sqlitebrowser/default.nix  | 22 +++++++++++++++----
 .../sqlitebrowser/no-custom-qscintilla.patch  | 10 +++++++++
 2 files changed, 28 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/tools/database/sqlitebrowser/no-custom-qscintilla.patch

diff --git a/pkgs/development/tools/database/sqlitebrowser/default.nix b/pkgs/development/tools/database/sqlitebrowser/default.nix
index 054eabdb5e43..17c081eb6f4d 100644
--- a/pkgs/development/tools/database/sqlitebrowser/default.nix
+++ b/pkgs/development/tools/database/sqlitebrowser/default.nix
@@ -1,5 +1,6 @@
-{ mkDerivation, lib, fetchFromGitHub, cmake, antlr
-, qtbase, qttools, qscintilla, sqlite }:
+{ mkDerivation, lib, fetchFromGitHub, qmake, antlr, qscintilla
+, qtbase, qttools, sqlite
+}:
 
 mkDerivation rec {
   version = "3.10.1";
@@ -12,12 +13,21 @@ mkDerivation rec {
     sha256 = "1brzam8yv6sbdmbqsp7vglhd6wlx49g2ap8llr271zrkld4k3kar";
   };
 
+  patches = [
+    ./no-custom-qscintilla.patch
+  ];
+
   buildInputs = [ qtbase qscintilla sqlite ];
 
-  nativeBuildInputs = [ cmake antlr qttools ];
+  nativeBuildInputs = [ qmake antlr qttools ];
 
   enableParallelBuilding = true;
 
+  qmakeFlags = [
+    "QMAKE_RELEASE=${qttools.dev}/bin/lrelease"
+    "QMAKE_LUPDATE=${qttools.dev}/bin/lupdate"
+  ];
+
   # We have to patch out Test and PrintSupport to make this work with Qt 5.9
   # It can go when the application supports 5.9
   postPatch = ''
@@ -29,11 +39,15 @@ mkDerivation rec {
       --replace PrintSupport ""
   '';
 
+  preInstall = ''
+    substituteInPlace "src/src.pro" --replace "/usr/local" $out
+  '';
+
   meta = with lib; {
     description = "DB Browser for SQLite";
     homepage = http://sqlitebrowser.org/;
     license = licenses.gpl3;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ ma27 ];
     platforms = platforms.linux; # can only test on linux
   };
 }
diff --git a/pkgs/development/tools/database/sqlitebrowser/no-custom-qscintilla.patch b/pkgs/development/tools/database/sqlitebrowser/no-custom-qscintilla.patch
new file mode 100644
index 000000000000..32b31d669fa8
--- /dev/null
+++ b/pkgs/development/tools/database/sqlitebrowser/no-custom-qscintilla.patch
@@ -0,0 +1,10 @@
+diff --git a/sqlitebrowser.pro b/sqlitebrowser.pro
+index 95d4e89..78d526c 100644
+--- a/sqlitebrowser.pro
++++ b/sqlitebrowser.pro
+@@ -5,5 +5,4 @@ CONFIG += debug_and_release
+ SUBDIRS = libs/antlr-2.7.7/antlr.pro \
+     libs/qhexedit/qhexedit.pro \
+     libs/qcustomplot-source/qcustomplot.pro \
+-    libs/qscintilla/Qt4Qt5/qscintilla.pro \
+     src
