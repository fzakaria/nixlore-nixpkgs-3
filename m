From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/36] environment.etc change type: libinput.nix
Date: Sun, 25 Aug 2019 18:40:40 +0000
Message-ID: <67458.patch.6438a756c3f5@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/6438a756c3f5d567cbe0ef283d1df8f51c260369
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/hardware/libinput.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
index a0a5e2656852..2a7d6ba823f4 100644
--- a/nixos/modules/services/x11/hardware/libinput.nix
+++ b/nixos/modules/services/x11/hardware/libinput.nix
@@ -2,8 +2,9 @@
 
 with lib;
 
-let cfg = config.services.xserver.libinput;
-    xorgBool = v: if v then "on" else "off";
+let
+  cfg = config.services.xserver.libinput;
+  xorgBool = v: if v then "on" else "off";
 in {
 
   options = {
@@ -198,12 +199,7 @@ in {
 
     environment.systemPackages = [ pkgs.xorg.xf86inputlibinput ];
 
-    environment.etc = [
-      (let cfgPath = "X11/xorg.conf.d/40-libinput.conf"; in {
-        source = pkgs.xorg.xf86inputlibinput.out + "/share/" + cfgPath;
-        target = cfgPath;
-      })
-    ];
+    environment.etc."X11/xorg.conf.d/40-libinput.conf".source = pkgs.xorg.xf86inputlibinput.out + "/share/X11/xorg.conf.d/40-libinput.conf";
 
     services.udev.packages = [ pkgs.libinput.out ];
 
