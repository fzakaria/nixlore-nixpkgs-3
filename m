From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] qt5: add qtdeclarative to nativeBuildInputs for qmlcachegen
Date: Sat, 12 Dec 2026 15:20:32 +0000
Message-ID: <601400.patch.48f248e00c9d@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/48f248e00c9d910d0270de9e58198b355c732bc5
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152032.8mUHkLEVQKooF_-QAuy630if38Zb3meSpn0yghqydhk@z>

qtgraphicaleffects, qtquickcontrols, qtquickcontrols2 and qtvirtualkeyboard run qmlcachegen during the build.
---
 pkgs/development/libraries/qt-5/modules/qtgraphicaleffects.nix | 3 +++
 pkgs/development/libraries/qt-5/modules/qtquickcontrols.nix    | 3 +++
 pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix   | 3 +++
 pkgs/development/libraries/qt-5/modules/qtvirtualkeyboard.nix  | 3 +++
 4 files changed, 12 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtgraphicaleffects.nix b/pkgs/development/libraries/qt-5/modules/qtgraphicaleffects.nix
index df1c9bf14884..e92e096bdb02 100644
--- a/pkgs/development/libraries/qt-5/modules/qtgraphicaleffects.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtgraphicaleffects.nix
@@ -3,6 +3,9 @@
 qtModule {
   pname = "qtgraphicaleffects";
   propagatedBuildInputs = [ qtdeclarative ];
+  nativeBuildInputs = [
+    qtdeclarative # qmlcachegen
+  ];
   outputs = [
     "out"
     "dev"
diff --git a/pkgs/development/libraries/qt-5/modules/qtquickcontrols.nix b/pkgs/development/libraries/qt-5/modules/qtquickcontrols.nix
index 3b78a2a6c87e..89c8edfe8891 100644
--- a/pkgs/development/libraries/qt-5/modules/qtquickcontrols.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtquickcontrols.nix
@@ -3,4 +3,7 @@
 qtModule {
   pname = "qtquickcontrols";
   propagatedBuildInputs = [ qtdeclarative ];
+  nativeBuildInputs = [
+    qtdeclarative # qmlcachegen
+  ];
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix b/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix
index 041a00174374..71bd32fd420e 100644
--- a/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix
@@ -3,6 +3,9 @@
 qtModule {
   pname = "qtquickcontrols2";
   propagatedBuildInputs = [ qtdeclarative ];
+  nativeBuildInputs = [
+    qtdeclarative # qmlcachegen
+  ];
   outputs = [
     "out"
     "dev"
diff --git a/pkgs/development/libraries/qt-5/modules/qtvirtualkeyboard.nix b/pkgs/development/libraries/qt-5/modules/qtvirtualkeyboard.nix
index ca2b08531c86..91c2c6b494d1 100644
--- a/pkgs/development/libraries/qt-5/modules/qtvirtualkeyboard.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtvirtualkeyboard.nix
@@ -8,6 +8,9 @@
 
 qtModule {
   pname = "qtvirtualkeyboard";
+  nativeBuildInputs = [
+    qtdeclarative # qmlcachegen
+  ];
   propagatedBuildInputs = [
     qtbase
     qtdeclarative
