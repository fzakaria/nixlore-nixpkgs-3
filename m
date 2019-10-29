From: "Benedikt Hunger" <bene@aqtiv.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pythonPackages.qscintilla-qt5: fix build
Date: Tue, 29 Oct 2019 12:57:39 +0000
Message-ID: <72249.patch.bce18ad3fd88@nixpkgs.nixlore.dev>
In-Reply-To: <72249@nixpkgs.nixlore.dev>
References: <72249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72249/commits/bce18ad3fd88c02a5758149d44faa428ac37f03f
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b27bdf4ec8a02c1c956b15c344069f492b4babc6)
---
 pkgs/development/python-modules/qscintilla-qt5/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/qscintilla-qt5/default.nix b/pkgs/development/python-modules/qscintilla-qt5/default.nix
index 16369c73ea29..06c9ebc8ed42 100644
--- a/pkgs/development/python-modules/qscintilla-qt5/default.nix
+++ b/pkgs/development/python-modules/qscintilla-qt5/default.nix
@@ -20,6 +20,8 @@ buildPythonPackage {
     lndir ${pyqt5} $out
     rm -rf "$out/nix-support"
     cd Python
+    substituteInPlace configure.py \
+      --replace "qmake = {'CONFIG': 'qscintilla2'}" "qmake = {'CONFIG': 'qscintilla2', 'QT': 'widgets printsupport'}"
     ${python.executable} ./configure.py \
       --pyqt=PyQt5 \
       --destdir=$out/${python.sitePackages}/PyQt5 \
@@ -37,6 +39,5 @@ buildPythonPackage {
     license = licenses.lgpl21Plus;
     maintainers = with maintainers; [ lsix ];
     homepage = https://www.riverbankcomputing.com/software/qscintilla/;
-    broken = true;
   };
 }
