From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qmlbox2d: 2018-03-16 -> 2018-04-06
Date: Thu, 03 May 2018 15:26:58 +0000
Message-ID: <39932.patch.539cbb5ba49e@nixpkgs.nixlore.dev>
In-Reply-To: <39932@nixpkgs.nixlore.dev>
References: <39932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39932/commits/539cbb5ba49eddb8eb259300a2c07832a104fe27
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, no longer force the Qt version to 5.9.
---
 .../libraries/qmlbox2d/default.nix            | 28 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  3 +-
 2 files changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/qmlbox2d/default.nix b/pkgs/development/libraries/qmlbox2d/default.nix
index 630f606c2e54..6a100493e6a6 100644
--- a/pkgs/development/libraries/qmlbox2d/default.nix
+++ b/pkgs/development/libraries/qmlbox2d/default.nix
@@ -1,19 +1,23 @@
-{stdenv, qtdeclarative, fetchFromGitHub, qmake }:
+{ stdenv, fetchFromGitHub, qmake, qtdeclarative }:
+
 stdenv.mkDerivation rec {
-  name = "qml-box2d-2018-03-16";
+  name = "qml-box2d-${version}";
+  version = "2018-04-06";
+
   src = fetchFromGitHub {
-    owner = "qml-box2d";
-    repo = "qml-box2d";
-    sha256 = "1fbsvv28b4r0szcv8bk5gxpf8v534jp2axyfp438384sy757wsq2";
-    rev = "21e57f1";
+    owner  = "qml-box2d";
+    repo   = "qml-box2d";
+    rev    = "b7212d5640701f93f0cd88fbd3a32c619030ae62";
+    sha256 = "0gb8limy6ck23z3k0k2j7c4c4s95p40f6lbzk4szq7fjnnw22kb7";
   };
 
-  enableParallelBuilding = true;
   nativeBuildInputs = [ qmake ];
 
   buildInputs = [ qtdeclarative ];
 
-  patchPhase = ''
+  enableParallelBuilding = true;
+
+  postPatch = ''
     substituteInPlace box2d.pro \
       --replace '$$[QT_INSTALL_QML]' "/$qtQmlPrefix/"
     qmakeFlags="$qmakeFlags PREFIXSHORTCUT=$out"
@@ -22,10 +26,10 @@ stdenv.mkDerivation rec {
   installFlags = [ "INSTALL_ROOT=$(out)" ];
 
   meta = with stdenv.lib; {
-    description = "A QML plugin for Box2D engine";
-    homepage = "https://github.com/qml-box2d/qml-box2d";
-    maintainers = [ maintainers.guibou ];
-    platforms = platforms.linux;
+    description = "A QML plugin for the Box2D engine";
+    homepage = https://github.com/qml-box2d/qml-box2d;
     license = licenses.zlib;
+    maintainers = with maintainers; [ guibou ];
+    platforms = platforms.linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c8acb7cff0e..57defb39767c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11366,7 +11366,8 @@ with pkgs;
     qca-qt5 = callPackage ../development/libraries/qca-qt5 { };
 
     qmltermwidget = callPackage ../development/libraries/qmltermwidget { };
-    qmlbox2d = libsForQt59.callPackage ../development/libraries/qmlbox2d { };
+
+    qmlbox2d = callPackage ../development/libraries/qmlbox2d { };
 
     qscintilla = callPackage ../development/libraries/qscintilla {
       withQt5 = true;
