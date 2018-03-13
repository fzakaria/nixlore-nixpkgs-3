From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] gnome3.gnome-shell: add NetworkManagerApplet
Date: Tue, 13 Mar 2018 02:33:43 +0000
Message-ID: <36893.patch.19f80a70be09@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893/commits/19f80a70be09b8ae88b873c08496d65f1aaf543e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to fix `imports.gi.NMA`
---
 pkgs/desktops/gnome-3/core/gnome-shell/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/core/gnome-shell/default.nix b/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
index 7803bfb638d2..70177d0a516e 100644
--- a/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
+++ b/pkgs/desktops/gnome-3/core/gnome-shell/default.nix
@@ -37,11 +37,13 @@ in stdenv.mkDerivation rec {
     libXtst gjs mutter libpulseaudio evolution-data-server
     libical gtk gstreamer gdm libcanberra-gtk3 geoclue2
     defaultIconTheme gnome3.gnome-bluetooth
-    libgweather # not declared at build time, but typelib is needed at runtime
     gnome3.gnome-clocks # schemas needed
     at-spi2-core upower ibus gnome-desktop telepathy-logger gnome3.gnome-settings-daemon
     gst_all_1.gst-plugins-good # recording
     gobjectIntrospection
+
+    # not declared at build time, but typelib is needed at runtime
+    libgweather networkmanagerapplet
   ];
   propagatedUserEnvPkgs = [
     # Needed to support on-screen keyboard used with touch screen devices
