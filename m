From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qbs: 1.8 -> 1.12.1
Date: Wed, 07 Nov 2018 12:33:33 +0000
Message-ID: <49869.patch.de9aaa0296e9@nixpkgs.nixlore.dev>
In-Reply-To: <49869@nixpkgs.nixlore.dev>
References: <49869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49869/commits/de9aaa0296e931a0357d9d169ae35df184b680f1
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/qbs/default.nix      | 32 ++++++-------------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 11 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/tools/build-managers/qbs/default.nix b/pkgs/development/tools/build-managers/qbs/default.nix
index dc2d545a7654..99fb9090c0d5 100644
--- a/pkgs/development/tools/build-managers/qbs/default.nix
+++ b/pkgs/development/tools/build-managers/qbs/default.nix
@@ -1,41 +1,29 @@
-{ stdenv, qt5, fetchFromGitHub }:
+{ stdenv, fetchFromGitHub, qmake, qtbase, qtscript }:
 
 stdenv.mkDerivation rec {
   name = "qbs-${version}";
 
-  version = "1.8";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
-    owner = "qt-labs";
+    owner = "qbs";
     repo = "qbs";
-    rev = "fa9c21d6908e0dad805113f570ac883c1dc5067a";
-    sha256 = "1manriz75rav1vldkk829yk1la9md4m872l5ykl9m982i9801d9g";
+    rev = "v${version}";
+    sha256 = "14b7bz07yfrmbry57n3xh8w4nbapm6aknk45fgi7ljvsfzp85fzl";
   };
 
-  enableParallelBuilding = true;
-
-  buildInputs = with qt5; [
-    qtbase
-    qtscript
-  ];
+  nativeBuildInputs = [ qmake ];
 
-  installFlags = [ "INSTALL_ROOT=$(out)" ];
+  qmakeFlags = [ "QBS_INSTALL_PREFIX=$(out)" "qbs.pro" ];
 
-  buildPhase = ''
-    # From http://doc.qt.io/qbs/building.html
-    qmake -r qbs.pro
-    make
-  '';
+  buildInputs = [ qtbase qtscript ];
 
-  postInstall = ''
-    mv $out/usr/local/* "$out"
-  '';
+  enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
     description = "A tool that helps simplify the build process for developing projects across multiple platforms";
-    license = licenses.lgpl21;
+    license = licenses.lgpl3;
     maintainers = with maintainers; [ expipiplus1 ];
-    inherit version;
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9d391528bf05..ed8937bfe6d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11843,7 +11843,7 @@ with pkgs;
 
   re2 = callPackage ../development/libraries/re2 { };
 
-  qbs = callPackage ../development/tools/build-managers/qbs { };
+  qbs = libsForQt5.callPackage ../development/tools/build-managers/qbs { };
 
   qca2 = callPackage ../development/libraries/qca2 { qt = qt4; };
   qca2-qt5 = qca2.override { qt = qt5.qtbase; };
