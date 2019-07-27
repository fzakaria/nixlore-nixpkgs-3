From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] Change the default arguments for minimal and non minimal
Date: Sat, 27 Jul 2019 20:22:25 +0000
Message-ID: <65480.patch.6484a7339b06@nixpkgs.nixlore.dev>
In-Reply-To: <65480@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480/commits/6484a7339b06eb9641f95d83c03cf5bbcc19bdb8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/syncthingtray/default.nix |  8 ++++----
 pkgs/top-level/all-packages.nix                  | 12 ++++++------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
index 0dc745489b37..0dc8f3bf38e4 100644
--- a/pkgs/applications/misc/syncthingtray/default.nix
+++ b/pkgs/applications/misc/syncthingtray/default.nix
@@ -12,10 +12,10 @@
 , kio
 , plasma-framework
 , qttools
-, webviewSupport ? false
-, jsSupport ? false
-, kioPluginSupport ? false
-, plasmoidSupport  ? false
+, webviewSupport ? true
+, jsSupport ? true
+, kioPluginSupport ? true
+, plasmoidSupport  ? true
 , systemdSupport ? true
 }:
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d4aa834009a..aaed03c8933b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20749,12 +20749,12 @@ in
 
   syncthing-tray = callPackage ../applications/misc/syncthing-tray { };
 
-  syncthingtray-minimal = libsForQt5.callPackage ../applications/misc/syncthingtray { };
-  syncthingtray = libsForQt5.callPackage ../applications/misc/syncthingtray {
-    webviewSupport = true;
-    jsSupport = true;
-    kioPluginSupport = true;
-    plasmoidSupport = true;
+  syncthingtray = libsForQt5.callPackage ../applications/misc/syncthingtray { };
+  syncthingtray-minumal = libsForQt5.callPackage ../applications/misc/syncthingtray {
+    webviewSupport = false;
+    jsSupport = false;
+    kioPluginSupport = false;
+    plasmoidSupport = false;
     systemdSupport = true;
   };
 
