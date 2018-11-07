From: "Bartel Sielski" <bartel.sielski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhcpcd: add extraFlags option
Date: Wed, 07 Nov 2018 21:24:53 +0000
Message-ID: <49885.patch.3047e2f38b8e@nixpkgs.nixlore.dev>
In-Reply-To: <49885@nixpkgs.nixlore.dev>
References: <49885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49885/commits/3047e2f38b8e3aad20e08652a0d21afc506cb9d7
X-GitHub-Login: bartelsielski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dhcpcd.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index efdbca5d52e8..0f878d0c4253 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -136,6 +136,15 @@ in
       '';
     };
 
+    networking.dhcpcd.extraFlags = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      example = [ "--ipv6only" ];
+      description = ''
+         Additional command line flags to be passed to the dhcpcd daemon.
+      '';
+    };
+
     networking.dhcpcd.runHook = mkOption {
       type = types.lines;
       default = "";
@@ -177,7 +186,7 @@ in
         serviceConfig =
           { Type = "forking";
             PIDFile = "/run/dhcpcd.pid";
-            ExecStart = "@${dhcpcd}/sbin/dhcpcd dhcpcd -w --quiet ${optionalString cfg.persistent "--persistent"} --config ${dhcpcdConf}";
+            ExecStart = "@${dhcpcd}/sbin/dhcpcd dhcpcd -w --quiet ${optionalString cfg.persistent "--persistent"} --config ${dhcpcdConf} ${toString cfg.extraFlags}";
             ExecReload = "${dhcpcd}/sbin/dhcpcd --rebind";
             Restart = "always";
           };
