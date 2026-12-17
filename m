From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] redshift,gammastep: migrate custom arguments into default.nix
Date: Thu, 17 Dec 2026 02:07:03 +0000
Message-ID: <603480.patch.8b3d544f978f@nixpkgs.nixlore.dev>
In-Reply-To: <603480@nixpkgs.nixlore.dev>
References: <603480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603480/commits/8b3d544f978fa984637c18418d1a0b6fd4640d8a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/redshift/default.nix | 17 +++++++----------
 pkgs/top-level/all-packages.nix             | 11 +----------
 2 files changed, 8 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index 470d375a1698..d25a9054dbb5 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -10,13 +10,10 @@
   libtool,
   pkg-config,
   wrapGAppsHook3,
-  wrapPython,
   gobject-introspection,
   wayland-scanner,
   gtk3,
-  python,
-  pygobject3,
-  pyxdg,
+  python3Packages,
 
   withQuartz ? stdenv.hostPlatform.isDarwin,
   withRandr ? stdenv.hostPlatform.isLinux,
@@ -29,7 +26,7 @@
   withGeolocation ? true,
   withCoreLocation ? withGeolocation && stdenv.hostPlatform.isDarwin,
   withGeoclue ? withGeolocation && stdenv.hostPlatform.isLinux,
-  geoclue,
+  geoclue2,
   withAppIndicator ? stdenv.hostPlatform.isLinux,
   libappindicator,
   libayatana-appindicator,
@@ -63,9 +60,9 @@ let
         libtool
         pkg-config
         wrapGAppsHook3
-        wrapPython
+        python3Packages.wrapPython
         gobject-introspection
-        python
+        python3Packages.python
       ]
       ++ lib.optionals (pname == "gammastep") [ wayland-scanner ];
 
@@ -86,7 +83,7 @@ let
         gtk3
       ]
       ++ lib.optional withRandr libxcb
-      ++ lib.optional withGeoclue geoclue
+      ++ lib.optional withGeoclue geoclue2
       ++ lib.optional withDrm libdrm
       ++ lib.optional withVidmode libxxf86vm
       ++ lib.optional withAppIndicator (
@@ -94,8 +91,8 @@ let
       );
 
       pythonPath = [
-        pygobject3
-        pyxdg
+        python3Packages.pygobject3
+        python3Packages.pyxdg
       ];
 
       preConfigure = "./bootstrap";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3396e4d86929..fc34c5c4882d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9043,16 +9043,7 @@ with pkgs;
 
   xfce = recurseIntoAttrs (callPackage ../desktops/xfce { });
 
-  inherit
-    (callPackages ../applications/misc/redshift {
-      inherit (python3Packages)
-        python
-        pygobject3
-        pyxdg
-        wrapPython
-        ;
-      geoclue = geoclue2;
-    })
+  inherit (callPackages ../applications/misc/redshift { })
     redshift
     gammastep
     ;
