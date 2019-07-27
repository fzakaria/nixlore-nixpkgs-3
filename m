From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] Remove the 'enable' prefix from kio and plasmoid args
Date: Sat, 27 Jul 2019 20:22:24 +0000
Message-ID: <65480.patch.20c4c463c9b7@nixpkgs.nixlore.dev>
In-Reply-To: <65480@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480/commits/20c4c463c9b71e4e041c7ce70b8fb6f2f1980173
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/syncthingtray/default.nix | 12 ++++++------
 pkgs/top-level/all-packages.nix                  |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
index 4e4d31ef9f9b..0dc745489b37 100644
--- a/pkgs/applications/misc/syncthingtray/default.nix
+++ b/pkgs/applications/misc/syncthingtray/default.nix
@@ -14,8 +14,8 @@
 , qttools
 , webviewSupport ? false
 , jsSupport ? false
-, enableKioPluginSupport ? false
-, enablePlasmoidSupport  ? false
+, kioPluginSupport ? false
+, plasmoidSupport  ? false
 , systemdSupport ? true
 }:
 
@@ -33,8 +33,8 @@ mkDerivation rec {
   buildInputs = [ qtbase cpp-utilities qtutilities ]
     ++ lib.optionals webviewSupport [ qtwebengine ]
     ++ lib.optionals jsSupport [ qtdeclarative ]
-    ++ lib.optionals enableKioPluginSupport [ kio ]
-    ++ lib.optionals enablePlasmoidSupport [ extra-cmake-modules plasma-framework ]
+    ++ lib.optionals kioPluginSupport [ kio ]
+    ++ lib.optionals plasmoidSupport [ extra-cmake-modules plasma-framework ]
   ;
 
   nativeBuildInputs = [ cmake qttools ];
@@ -42,8 +42,8 @@ mkDerivation rec {
   cmakeFlags = [
     # See https://github.com/Martchus/syncthingtray/issues/42
     "-DQT_PLUGIN_DIR:STRING=${placeholder "out"}/lib/qt-5"
-  ] ++ lib.optionals (!enablePlasmoidSupport) ["-DNO_PLASMOID=ON"]
-    ++ lib.optionals (!enableKioPluginSupport) ["-DNO_FILE_ITEM_ACTION_PLUGIN=ON"]
+  ] ++ lib.optionals (!plasmoidSupport) ["-DNO_PLASMOID=ON"]
+    ++ lib.optionals (!kioPluginSupport) ["-DNO_FILE_ITEM_ACTION_PLUGIN=ON"]
     ++ lib.optionals systemdSupport ["-DSYSTEMD_SUPPORT=ON"]
   ;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92cb932494d6..0d4aa834009a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20753,8 +20753,8 @@ in
   syncthingtray = libsForQt5.callPackage ../applications/misc/syncthingtray {
     webviewSupport = true;
     jsSupport = true;
-    enableKioPluginSupport = true;
-    enablePlasmoidSupport = true;
+    kioPluginSupport = true;
+    plasmoidSupport = true;
     systemdSupport = true;
   };
 
