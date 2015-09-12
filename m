From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] WIP: qt: desperate attempts to make docs/examples available in qtcreator
Date: Sat, 12 Sep 2015 09:32:50 +0000
Message-ID: <9817.patch.52451f4932dd@nixpkgs.nixlore.dev>
In-Reply-To: <9817@nixpkgs.nixlore.dev>
References: <9817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9817/commits/52451f4932ddb959434325d8d5ea13e08bbdd007
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/qt-env.nix | 2 ++
 pkgs/top-level/all-packages.nix            | 6 ++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/qt-env.nix b/pkgs/development/libraries/qt-5/qt-env.nix
index e6973015acaa..54a3faa5ac18 100644
--- a/pkgs/development/libraries/qt-5/qt-env.nix
+++ b/pkgs/development/libraries/qt-5/qt-env.nix
@@ -14,6 +14,8 @@ Plugins = lib/qt5/plugins
 Imports = lib/qt5/imports
 Qml2Imports = lib/qt5/qml
 Documentation = share/doc/qt5
+Examples = share/doc/qt5/examples
+Help/InstalledExamples = share/doc/qt5/examples
 EOF
 
 for pkg in $paths $qtbase; do
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9fa5528b2330..1f99d3a0d4aa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7906,10 +7906,12 @@ let
   qtEnv = callPackage ../development/libraries/qt-5/qt-env.nix {};
 
   qt5Full = appendToName "full" (qtEnv {
-    qtbase = qt5.base;
-    paths = lib.filter lib.isDerivation (lib.attrValues qt5);
+    qtbase = qt5-with-docs.base;
+    paths = lib.filter lib.isDerivation (lib.attrValues qt5-with-docs);
   });
 
+  qt5-with-docs = qt5.override { buildDocs = true; buildExamples = true; };
+
   qtcreator = callPackage ../development/qtcreator {
     qtLib = qt54.override { buildDocs = true; buildExamples = true; };
     withDocumentation = true;
