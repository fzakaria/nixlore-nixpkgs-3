From: "AmineChikhaoui" <amine.chikhaoui91@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix xfce4-13.xfce4-mixer build https://hydra.nixos.org/build/80708915.
Date: Mon, 03 Sep 2018 11:11:55 +0000
Message-ID: <45971.patch.beba6c033d34@nixpkgs.nixlore.dev>
In-Reply-To: <45971@nixpkgs.nixlore.dev>
References: <45971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45971/commits/beba6c033d346d1c4b2585ff5d0d067a70f55374
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce4-13/xfce4-mixer/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce4-13/xfce4-mixer/default.nix b/pkgs/desktops/xfce4-13/xfce4-mixer/default.nix
index 266b05199ddb..2525e7fb75a7 100644
--- a/pkgs/desktops/xfce4-13/xfce4-mixer/default.nix
+++ b/pkgs/desktops/xfce4-13/xfce4-mixer/default.nix
@@ -1,4 +1,4 @@
-{ mkXfceDerivation, automakeAddFlags, dbus-glib, gtk2, libxfce4ui, libxfce4util, xfce4-panel, xfconf }:
+{ mkXfceDerivation, automakeAddFlags, dbus-glib, gst-plugins-base, gtk2, libunique, libxfce4ui, libxfce4util, xfce4-panel, xfconf }:
 
 mkXfceDerivation rec {
   category = "apps";
@@ -17,6 +17,8 @@ mkXfceDerivation rec {
   buildInputs = [
     dbus-glib
     gtk2
+    gst-plugins-base
+    libunique
     libxfce4ui
     libxfce4util
     xfce4-panel
