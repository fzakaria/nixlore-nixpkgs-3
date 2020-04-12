From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/31] dumbly add passthrus to some qt packages
Date: Sun, 12 Apr 2020 20:51:05 +0000
Message-ID: <85103.patch.c0dab185c18e@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/c0dab185c18e525f406e3cd706264f557d8a00d5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtbase.nix        | 8 +++++++-
 pkgs/development/libraries/qt-5/modules/qtcharts.nix      | 6 ++++++
 pkgs/development/libraries/qt-5/modules/qtdeclarative.nix | 6 ++++++
 pkgs/development/libraries/qt-5/modules/qtmultimedia.nix  | 6 ++++++
 .../libraries/qt-5/modules/qtquickcontrols2.nix           | 6 ++++++
 pkgs/development/libraries/qt-5/modules/qtsvg.nix         | 6 ++++++
 pkgs/development/libraries/qt-5/modules/qtwayland.nix     | 6 ++++++
 7 files changed, 43 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index a4c12793abb3..f629492507e5 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -35,7 +35,7 @@ let
     if compareVersion "5.12.4" < 0 then ".qmake.cache" else ".qmake.stash";
 in
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
 
   name = "qtbase-${version}";
   inherit qtCompatVersion src version;
@@ -161,6 +161,12 @@ stdenv.mkDerivation {
   qtPluginPrefix = "lib/qt-${qtCompatVersion}/plugins";
   qtQmlPrefix = "lib/qt-${qtCompatVersion}/qml";
   qtDocPrefix = "share/doc/qt-${qtCompatVersion}";
+  passthru = {
+    propagateEnv = {
+      QT_PLUGIN_PATH = "%bin%/${qtPluginPrefix}";
+      # QML2_PLUGIN_PATH = "%bin%/${qtQmlPrefix}";
+    };
+  };
 
   setOutputFlags = false;
   preConfigure = ''
diff --git a/pkgs/development/libraries/qt-5/modules/qtcharts.nix b/pkgs/development/libraries/qt-5/modules/qtcharts.nix
index 84d3a17ea8ce..c0f46cebcc30 100644
--- a/pkgs/development/libraries/qt-5/modules/qtcharts.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtcharts.nix
@@ -4,4 +4,10 @@ qtModule {
   name = "qtcharts";
   qtInputs = [ qtbase qtdeclarative ];
   outputs = [ "out" "dev" "bin" ];
+  passthru = {
+    propagateEnv = {
+      QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
+      QML2_PLUGIN_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+    };
+  };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
index b611282294c6..85ebd61c302b 100644
--- a/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtdeclarative.nix
@@ -23,4 +23,10 @@ qtModule {
     "bin/qmlscene"
     "bin/qmltestrunner"
   ];
+  passthru = {
+    propagateEnv = {
+      QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
+      QML2_PLUGIN_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+    };
+  };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
index d0bab88b2f21..bfb303f44b42 100644
--- a/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtmultimedia.nix
@@ -13,4 +13,10 @@ qtModule {
   outputs = [ "bin" "dev" "out" ];
   qmakeFlags = [ "GST_VERSION=1.0" ];
   NIX_LDFLAGS = optionalString (stdenv.isDarwin) "-lobjc";
+  passthru = {
+    propagateEnv = {
+      QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
+      QML2_PLUGIN_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+    };
+  };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix b/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix
index a9522f4b1f0c..5d2fa086f9ca 100644
--- a/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtquickcontrols2.nix
@@ -4,4 +4,10 @@ qtModule {
   name = "qtquickcontrols2";
   qtInputs = [ qtdeclarative ];
   outputs = [ "out" "dev" "bin" ];
+  passthru = {
+    propagateEnv = {
+      # QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
+      QML2_PLUGIN_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+    };
+  };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtsvg.nix b/pkgs/development/libraries/qt-5/modules/qtsvg.nix
index 3ce68e56e412..7ec1189acab0 100644
--- a/pkgs/development/libraries/qt-5/modules/qtsvg.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtsvg.nix
@@ -4,4 +4,10 @@ qtModule {
   name = "qtsvg";
   qtInputs = [ qtbase ];
   outputs = [ "out" "dev" "bin" ];
+  passthru = {
+    propagateEnv = {
+      QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
+      # QML2_PLUGIN_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+    };
+  };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtwayland.nix b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
index c7a7704f2837..c12b04dd9dc8 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
@@ -6,4 +6,10 @@ qtModule {
   buildInputs = [ wayland ];
   nativeBuildInputs = [ pkgconfig ];
   outputs = [ "out" "dev" "bin" ];
+  passthru = {
+    propagateEnv = {
+      QT_PLUGIN_PATH = "%bin%/${qtbase.qtPluginPrefix}";
+      QML2_PLUGIN_PATH = "%bin%/${qtbase.qtQmlPrefix}";
+    };
+  };
 }
