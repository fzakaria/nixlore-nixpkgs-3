From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] plasma-hud: Remove bashism
Date: Sun, 24 Nov 2019 23:01:53 +0000
Message-ID: <74085.patch.e73ab8c1a6fe@nixpkgs.nixlore.dev>
In-Reply-To: <74085@nixpkgs.nixlore.dev>
References: <74085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74085/commits/e73ab8c1a6fee514b4818e48c14a80486a74ed31
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/misc/plasma-hud/default.nix | 21 ++++++++++++---------
 pkgs/top-level/all-packages.nix  |  1 -
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/misc/plasma-hud/default.nix b/pkgs/misc/plasma-hud/default.nix
index 880c849512e5..557feac07932 100644
--- a/pkgs/misc/plasma-hud/default.nix
+++ b/pkgs/misc/plasma-hud/default.nix
@@ -1,6 +1,6 @@
-{lib, python3, fetchFromGitHub, rofi, gobject-introspection}:
-with python3.pkgs;
-buildPythonApplication rec{
+{ lib, python3, fetchFromGitHub, rofi, gobject-introspection }:
+
+python3.pkgs.buildPythonApplication rec{
   pname = "plasma-hud";
   version = "19.10.1";
 
@@ -11,7 +11,7 @@ buildPythonApplication rec{
     sha256 = "19vlc156jfdamw7q1pc78fmlf0h3sff5ar3di9j316vbb60js16l";
   };
 
-  propagatedBuildInputs = [
+  propagatedBuildInputs = with python3.pkgs; [
     rofi
     dbus-python
     setproctitle
@@ -23,16 +23,19 @@ buildPythonApplication rec{
   patchPhase = ''
     sed -i "s:/usr/lib/plasma-hud:$out/bin:" etc/xdg/autostart/plasma-hud.desktop
   '';
+
   installPhase = ''
-    patchShebangs
-    mkdir -p $out/{bin,etc/xdg/autostart}
-    cp -r {$src/usr/lib/plasma-hud,$out/bin}/plasma-hud
-    cp -r {$src,$out}/etc
+    patchShebangs $out/bin/plasma-hud
+    mkdir -p $out/bin $out/etc/xdg/autostart
+    cp -r $src/usr/lib/plasma-hud/plasma-hud $out/bin/plasma-hud
+    cp -r $src/etc $out/etc
   '';
+
   meta = with lib;{
-    license = licenses.gpl2;
+    license = licenses.gpl2Only;
     homepage = "https://github.com/Zren/plasma-hud";
     platforms = platforms.unix;
     description = "Run menubar commands, much like the Unity 7 Heads-Up Display (HUD)";
+    maintainers = with maintainers; [ pasqui23 ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e66e9623ed2..4ad623c2195e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13539,7 +13539,6 @@ in
 
   plasma-hud = callPackage ../misc/plasma-hud/default.nix { };
 
-
   re2 = callPackage ../development/libraries/re2 { };
 
   qbs = libsForQt5.callPackage ../development/tools/build-managers/qbs { };
