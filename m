From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnome3.mutter: add wayland eglstream support
Date: Tue, 23 Apr 2019 17:44:40 +0000
Message-ID: <60100.patch.2f62281bef10@nixpkgs.nixlore.dev>
In-Reply-To: <60100@nixpkgs.nixlore.dev>
References: <60100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60100/commits/2f62281bef103c48d4d801c43f36f91a298fcfe0
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should make it possible to launch wayland sessions using nvidia hardware.
---
 pkgs/desktops/gnome-3/core/mutter/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/gnome-3/core/mutter/default.nix b/pkgs/desktops/gnome-3/core/mutter/default.nix
index 2c305f002fd5..80fa4ac999e8 100644
--- a/pkgs/desktops/gnome-3/core/mutter/default.nix
+++ b/pkgs/desktops/gnome-3/core/mutter/default.nix
@@ -7,6 +7,7 @@
 , xorgserver
 , python3
 , wrapGAppsHook
+, egl-wayland
 }:
 
 stdenv.mkDerivation rec {
@@ -20,6 +21,8 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "-Dxwayland-path=${xwayland}/bin/Xwayland"
+    "-Dwayland_eglstream=true"
+    "-Degl_device=true"
   ];
 
   propagatedBuildInputs = [
@@ -45,6 +48,7 @@ stdenv.mkDerivation rec {
     libcanberra-gtk3 zenity xkeyboard_config libxkbfile
     libxkbcommon pipewire xwayland
     gnome-settings-daemon
+    egl-wayland
   ];
 
   patches = [
