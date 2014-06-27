From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: add upstreamSystemWants option
Date: Fri, 27 Jun 2014 09:24:43 +0000
Message-ID: <3106.patch.0365b828eb29@nixpkgs.nixlore.dev>
In-Reply-To: <3106@nixpkgs.nixlore.dev>
References: <3106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3106/commits/0365b828eb2939e5b6e51e78236242706795f717
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 51ebca7dd43c..9248ae489d20 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -167,15 +167,6 @@ let
       "emergency.service"
     ];
 
-  upstreamSystemWants =
-    [ #"basic.target.wants"
-      "sysinit.target.wants"
-      "sockets.target.wants"
-      "local-fs.target.wants"
-      "multi-user.target.wants"
-      "timers.target.wants"
-    ];
-
   upstreamUserUnits =
     [ "basic.target"
       "default.target"
@@ -567,6 +558,21 @@ in
       '';
     };
 
+    systemd.upstreamSystemWants = mkOption {
+      type = types.listOf types.str;
+      default = [
+        #"basic.target.wants"
+        "sysinit.target.wants"
+        "sockets.target.wants"
+        "local-fs.target.wants"
+        "multi-user.target.wants"
+        "timers.target.wants"
+      ];
+      description = ''
+        List of upstream system target units you want.
+      '';
+    };
+
     systemd.extraConfig = mkOption {
       default = "";
       type = types.lines;
@@ -706,7 +712,7 @@ in
     environment.systemPackages = [ systemd ];
 
     environment.etc."systemd/system".source =
-      generateUnits "system" cfg.units upstreamSystemUnits upstreamSystemWants;
+      generateUnits "system" cfg.units upstreamSystemUnits cfg.upstreamSystemWants;
 
     environment.etc."systemd/user".source =
       generateUnits "user" cfg.user.units upstreamUserUnits [];
