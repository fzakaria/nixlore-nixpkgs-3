From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/upower: remove package option
Date: Wed, 27 Mar 2019 18:39:19 +0000
Message-ID: <58455.patch.a4b3b9d17f86@nixpkgs.nixlore.dev>
In-Reply-To: <58455@nixpkgs.nixlore.dev>
References: <58455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58455/commits/a4b3b9d17f8609439b931afebef41d0022ae1216
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't had another upower package in nixpkgs since 2a2cb8354ec
---
 nixos/modules/services/hardware/upower.nix | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
index 1da47349c077..277b6e65e307 100644
--- a/nixos/modules/services/hardware/upower.nix
+++ b/nixos/modules/services/hardware/upower.nix
@@ -24,16 +24,6 @@ in
         '';
       };
 
-      package = mkOption {
-        type = types.package;
-        default = pkgs.upower;
-        defaultText = "pkgs.upower";
-        example = lib.literalExample "pkgs.upower";
-        description = ''
-          Which upower package to use.
-        '';
-      };
-
     };
 
   };
@@ -43,11 +33,11 @@ in
 
   config = mkIf cfg.enable {
 
-    environment.systemPackages = [ cfg.package ];
+    environment.systemPackages = [ pkgs.upower ];
 
-    services.dbus.packages = [ cfg.package ];
+    services.dbus.packages = [ pkgs.upower ];
 
-    services.udev.packages = [ cfg.package ];
+    services.udev.packages = [ pkgs.upower ];
 
     systemd.services.upower =
       { description = "Power Management Daemon";
@@ -55,7 +45,7 @@ in
         serviceConfig =
           { Type = "dbus";
             BusName = "org.freedesktop.UPower";
-            ExecStart = "@${cfg.package}/libexec/upowerd upowerd";
+            ExecStart = "@${pkgs.upower}/libexec/upowerd upowerd";
             Restart = "on-failure";
             # Upstream lockdown:
             # Filesystem lockdown
