From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad broken in mysterious ways on 20.03
Date: Wed, 22 Apr 2020 06:02:21 +0000
Message-ID: <85707.c617569449@nixpkgs.nixlore.dev>
In-Reply-To: <85707@nixpkgs.nixlore.dev>
References: <85707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85707#issuecomment-617569449
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied the following patch to `nixpkgs` (edit - on commit 5272327), rebuilt (using `sudo nixos-rebuild switch -I nixpkgs=./nixpkgs`), and rebooted, and now the touchpad's working correctly. So yeah, might be a regression in libinput.
```diff
diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
index 9548ecb8ef6..f618d9c85ba 100644
--- a/nixos/modules/services/x11/hardware/libinput.nix
+++ b/nixos/modules/services/x11/hardware/libinput.nix
@@ -4,6 +4,9 @@ with lib;
 
 let cfg = config.services.xserver.libinput;
     xorgBool = v: if v then "on" else "off";
+
+    nixos-19-09 = import <nixos-19.09> {};
+
 in {
 
   options = {
@@ -198,19 +201,19 @@ in {
 
   config = mkIf cfg.enable {
 
-    services.xserver.modules = [ pkgs.xorg.xf86inputlibinput ];
+    services.xserver.modules = [ nixos-19-09.xorg.xf86inputlibinput ];
 
-    environment.systemPackages = [ pkgs.xorg.xf86inputlibinput ];
+    environment.systemPackages = [ nixos-19-09.xorg.xf86inputlibinput ];
 
     environment.etc =
       let cfgPath = "X11/xorg.conf.d/40-libinput.conf";
       in {
         ${cfgPath} = {
-          source = pkgs.xorg.xf86inputlibinput.out + "/share/" + cfgPath;
+          source = nixos-19-09.xorg.xf86inputlibinput.out + "/share/" + cfgPath;
         };
       };
 
-    services.udev.packages = [ pkgs.libinput.out ];
+    services.udev.packages = [ nixos-19-09.libinput.out ];
 
     services.xserver.config =
       ''
```
