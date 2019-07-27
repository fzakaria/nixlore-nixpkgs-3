From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] Default to qtwebengine and qtdeclarative
Date: Sat, 27 Jul 2019 20:22:21 +0000
Message-ID: <65480.patch.13f4af46d9f4@nixpkgs.nixlore.dev>
In-Reply-To: <65480@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480/commits/13f4af46d9f4d0d82ffe1a76c5f65e0a59d81f2a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use only boolean flags to control if these will be included
---
 pkgs/applications/misc/syncthingtray/default.nix | 10 +++++++---
 pkgs/top-level/all-packages.nix                  |  6 ++----
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
index 7940a1f74730..db526d9f085c 100644
--- a/pkgs/applications/misc/syncthingtray/default.nix
+++ b/pkgs/applications/misc/syncthingtray/default.nix
@@ -3,6 +3,8 @@
 , lib
 , fetchFromGitHub
 , qtbase
+, qtwebengine
+, qtdeclarative
 , extra-cmake-modules
 , cpp-utilities
 , qtutilities
@@ -10,8 +12,8 @@
 , kio
 , plasma-framework
 , qttools
-, webviewProvider ? null
-, jsProvider ? null
+, webviewSupport ? false
+, jsSupport ? false
 , enableKioPluginSupport ? false
 , enablePlasmoidSupport  ? false
 , systemdSupport ? true
@@ -28,7 +30,9 @@ mkDerivation rec {
     sha256 = "0ijwpwlwwbfh9fdfbwz6dgi6hpmaav2jm56mzxm6as50iwnb59fx";
   };
 
-  buildInputs = [ qtbase cpp-utilities qtutilities webviewProvider jsProvider ] 
+  buildInputs = [ qtbase cpp-utilities qtutilities ]
+    ++ lib.optionals webviewSupport [ qtwebengine ]
+    ++ lib.optionals jsSupport [ qtdeclarative ]
     ++ lib.optionals enableKioPluginSupport [ kio ]
     ++ lib.optionals enablePlasmoidSupport [ extra-cmake-modules plasma-framework ]
   ;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index edfae68099fe..92cb932494d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20751,10 +20751,8 @@ in
 
   syncthingtray-minimal = libsForQt5.callPackage ../applications/misc/syncthingtray { };
   syncthingtray = libsForQt5.callPackage ../applications/misc/syncthingtray {
-    # Could be qt5.qtwebengine as well
-    webviewProvider = qt5.qtwebkit;
-    # Could be qt5.qtdeclarative as well
-    jsProvider = qt5.qtscript;
+    webviewSupport = true;
+    jsSupport = true;
     enableKioPluginSupport = true;
     enablePlasmoidSupport = true;
     systemdSupport = true;
