From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] kde5.startkde: fix PATH
Date: Sun, 17 Apr 2016 00:17:49 +0000
Message-ID: <14770.patch.f418bd2dfaa0@nixpkgs.nixlore.dev>
In-Reply-To: <14770@nixpkgs.nixlore.dev>
References: <14770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14770/commits/f418bd2dfaa02aa4af6ee3cec64a050edfac2bcf
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-5/plasma-5.5/startkde/default.nix     | 21 ++++++++-----------
 .../kde-5/plasma-5.5/startkde/startkde.sh     |  3 ---
 2 files changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/desktops/kde-5/plasma-5.5/startkde/default.nix b/pkgs/desktops/kde-5/plasma-5.5/startkde/default.nix
index 13e248c0fb7c..30e986c21b4b 100644
--- a/pkgs/desktops/kde-5/plasma-5.5/startkde/default.nix
+++ b/pkgs/desktops/kde-5/plasma-5.5/startkde/default.nix
@@ -1,10 +1,8 @@
 { stdenv, lib, runCommand
-, dbus
+, dbus, qttools, socat
 , gnugrep, gnused
 , kconfig, kinit, kservice
 , plasma-workspace
-, qttools
-, socat
 , xmessage, xprop, xsetroot
 }:
 
@@ -12,15 +10,14 @@ let
 
   env = {
     inherit (stdenv) shell;
-    paths = [
-      dbus.tools
-      gnugrep gnused
-      kconfig kinit kservice
-      plasma-workspace
-      qttools
-      socat
-      xmessage xprop xsetroot
-    ];
+    paths = builtins.map (pkg: pkg.out or pkg)
+      [
+        dbus qttools socat
+        gnugrep gnused
+        kconfig kinit kservice
+        plasma-workspace
+        xmessage xprop xsetroot
+      ];
   };
 
 in runCommand "startkde" env ''
diff --git a/pkgs/desktops/kde-5/plasma-5.5/startkde/startkde.sh b/pkgs/desktops/kde-5/plasma-5.5/startkde/startkde.sh
index be374e7504d9..d839226a4562 100755
--- a/pkgs/desktops/kde-5/plasma-5.5/startkde/startkde.sh
+++ b/pkgs/desktops/kde-5/plasma-5.5/startkde/startkde.sh
@@ -2,9 +2,6 @@
 
 PATH="@prefix_PATH@:$PATH"
 
-export NIX_PROFILES
-echo "NIX_PROFILES=$NIX_PROFILES"
-
 # The KDE icon cache is supposed to update itself
 # automatically, but it uses the timestamp on the icon
 # theme directory as a trigger.  Since in Nix the
