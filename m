From: "Andrea Scarpino" <me@andreascarpino.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5: Add qtnetworkauth submodule
Date: Tue, 22 Aug 2017 20:58:07 +0000
Message-ID: <28480.patch.ab1075c0d5df@nixpkgs.nixlore.dev>
In-Reply-To: <28480@nixpkgs.nixlore.dev>
References: <28480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28480/commits/ab1075c0d5df8a4656b651d6c2c5f9da14bc2723
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.9/default.nix       | 7 ++++---
 pkgs/development/libraries/qt-5/5.9/qtnetworkauth.nix | 7 +++++++
 2 files changed, 11 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-5/5.9/qtnetworkauth.nix

diff --git a/pkgs/development/libraries/qt-5/5.9/default.nix b/pkgs/development/libraries/qt-5/5.9/default.nix
index 8f9be38fc882..1aa222e8827e 100644
--- a/pkgs/development/libraries/qt-5/5.9/default.nix
+++ b/pkgs/development/libraries/qt-5/5.9/default.nix
@@ -110,6 +110,7 @@ let
       qtmultimedia = callPackage ./qtmultimedia.nix {
         inherit gstreamer gst-plugins-base;
       };
+      qtnetworkauth = callPackage ./qtnetworkauth.nix {};
       qtquick1 = null;
       qtquickcontrols = callPackage ./qtquickcontrols.nix {};
       qtquickcontrols2 = callPackage ./qtquickcontrols2.nix {};
@@ -130,9 +131,9 @@ let
       env = callPackage ../qt-env.nix {};
       full = env "qt-${qtbase.version}" ([
         qtcharts qtconnectivity qtdeclarative qtdoc qtgraphicaleffects
-        qtimageformats qtlocation qtmultimedia qtquickcontrols qtscript
-        qtsensors qtserialport qtsvg qttools qttranslations qtwebsockets
-        qtx11extras qtxmlpatterns
+        qtimageformats qtlocation qtmultimedia qtnetworkauth qtquickcontrols
+        qtscript qtsensors qtserialport qtsvg qttools qttranslations
+        qtwebsockets qtx11extras qtxmlpatterns
       ] ++ optional (!stdenv.isDarwin) qtwayland
         ++ optional (stdenv.isDarwin) qtmacextras);
 
diff --git a/pkgs/development/libraries/qt-5/5.9/qtnetworkauth.nix b/pkgs/development/libraries/qt-5/5.9/qtnetworkauth.nix
new file mode 100644
index 000000000000..019654ad5c0b
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.9/qtnetworkauth.nix
@@ -0,0 +1,7 @@
+{ qtSubmodule, qtbase }:
+
+qtSubmodule {
+  name = "qtnetworkauth";
+  qtInputs = [ qtbase ];
+  outputs = [ "out" "dev" ];
+}
