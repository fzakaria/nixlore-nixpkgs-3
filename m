From: "jakobrs" <jakobrs100@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libinput: Add package and xf86inputlibinput.package options
Date: Wed, 22 Apr 2020 14:43:31 +0000
Message-ID: <85779.patch.3c9d19f4fbf9@nixpkgs.nixlore.dev>
In-Reply-To: <85779@nixpkgs.nixlore.dev>
References: <85779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85779/commits/3c9d19f4fbf99bd28a1566c879db01cb67c939ac
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/hardware/libinput.nix        | 27 ++++++++++++++++---
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
index 9548ecb8ef6d..c4f248966789 100644
--- a/nixos/modules/services/x11/hardware/libinput.nix
+++ b/nixos/modules/services/x11/hardware/libinput.nix
@@ -191,6 +191,25 @@ in {
         '';
       };
 
+      package = mkOption {
+        type = types.package;
+        default = pkgs.libinput;
+        defaultText = "pkgs.libinput";
+        description = ''
+          The libinput package to use.
+        '';
+      };
+
+      xf86inputlibinput = {
+        package = mkOption {
+          type = types.package;
+          default = pkgs.xorg.xf86inputlibinput;
+          defaultText = "pkgs.xorg.xf86inputlibinput";
+          description = ''
+            The xf86-input-libinput package to use.
+          '';
+        };
+      };
     };
 
   };
@@ -198,19 +217,19 @@ in {
 
   config = mkIf cfg.enable {
 
-    services.xserver.modules = [ pkgs.xorg.xf86inputlibinput ];
+    services.xserver.modules = [ cfg.xf86inputlibinput.package ];
 
-    environment.systemPackages = [ pkgs.xorg.xf86inputlibinput ];
+    environment.systemPackages = [ cfg.xf86inputlibinput.package ];
 
     environment.etc =
       let cfgPath = "X11/xorg.conf.d/40-libinput.conf";
       in {
         ${cfgPath} = {
-          source = pkgs.xorg.xf86inputlibinput.out + "/share/" + cfgPath;
+          source = cfg.xf86inputlibinput.package.out + "/share/" + cfgPath;
         };
       };
 
-    services.udev.packages = [ pkgs.libinput.out ];
+    services.udev.packages = [ cfg.package.out ];
 
     services.xserver.config =
       ''
