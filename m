From: "Benedikt Hunger" <bene@aqtiv.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.qscintilla-qt5: fix build
Date: Wed, 30 Oct 2019 14:19:55 +0000
Message-ID: <72302.patch.358f1c0c467f@nixpkgs.nixlore.dev>
In-Reply-To: <72302@nixpkgs.nixlore.dev>
References: <72302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72302/commits/358f1c0c467f3dd4d1072e5e83e91190739cd495
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9209dcf0303d6e85ae5741943d009aa54a579173)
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
