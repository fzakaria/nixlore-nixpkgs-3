From: "nrhelmi" <helmiinour@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Xray: Resolving Infinisil comments.
Date: Mon, 07 Jan 2019 14:27:12 +0000
Message-ID: <53565.patch.466b8ec90060@nixpkgs.nixlore.dev>
In-Reply-To: <53565@nixpkgs.nixlore.dev>
References: <53565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53565/commits/466b8ec900605280e64696b871d4aa855ab1e925
X-GitHub-Login: NRHelmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/aws-xray-daemon.nix    | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/monitoring/aws-xray-daemon.nix b/nixos/modules/services/monitoring/aws-xray-daemon.nix
index cda69c104aae..aa5d62cc7ab3 100644
--- a/nixos/modules/services/monitoring/aws-xray-daemon.nix
+++ b/nixos/modules/services/monitoring/aws-xray-daemon.nix
@@ -6,24 +6,21 @@ let
 
 cfg = config.services.aws-xray-daemon;
 
-configFile = pkgs.writeText "xray.yaml" cfg.configs;
+configFile = pkgs.writeText "xray.yaml" cfg.config;
 
 in
 {
   options.services.aws-xray-daemon = {
-    enable = mkOption {
-      description = "Whether to enable aws-xray-daemon service";
-      default = false;
-      type = types.bool;
-    };
+    enable = mkEnableOption "Whether to enable aws-xray-daemon service";
 
     package = mkOption {
       description = "Which aws-xray-daemon package to use";
       default = pkgs.aws-xray-daemon;
+      defaultText = "pkgs.aws-xray-daemon";
       type = types.package;
     };
 
-    configs = mkOption {
+    config = mkOption {
       description = "Aws xray configurations json or yaml formatted.";
       default = "Version: 2";
       type = types.str;
@@ -31,19 +28,14 @@ in
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
     systemd.services.aws-xray-daemon = {
       description = "aws xray daemon service";
       wantedBy = [ "multi-user.target" ];
       after = [ "networking.target" ];
       serviceConfig = {
+          DynamicUser = true;
           ExecStart = "${cfg.package.bin}/bin/daemon --config ${configFile}";
-          User = "xray";
       };
     };
-
-    users.users.xray = {
-      description = "xray user";
-    };
   };
 }
\ No newline at end of file
