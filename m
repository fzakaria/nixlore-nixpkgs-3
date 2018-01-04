From: "Kevin Hanselman" <kevin.hanselman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netdata: support adding extra packages to service PATH
Date: Thu, 04 Jan 2018 22:21:29 +0000
Message-ID: <33439.patch.a4308184aa7c@nixpkgs.nixlore.dev>
In-Reply-To: <33439@nixpkgs.nixlore.dev>
References: <33439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33439/commits/a4308184aa7c9b57a5483d368109bfc543f0a3b0
X-GitHub-Login: kevin-hanselman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #33366, although a fair number of python plugins seem to fail
for subsequent reasons (as triaged by viewing netdata's error.log).
---
 nixos/modules/services/monitoring/netdata.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index e1fde4fc9500..cf6ff6bce385 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -12,10 +12,19 @@ let
 in {
   options = {
     services.netdata = {
-      enable = mkOption {
-        default = false;
-        type = types.bool;
-        description = "Whether to enable netdata monitoring.";
+      enable = mkEnableOption "netdata";
+
+      extraPackages = mkOption {
+          type = with types; listOf package;
+          default = [];
+          example = literalExample ''
+            with pkgs; [ python3 lm_sensors ]
+          '';
+          description = ''
+            Extra packages available in the service context.
+
+            Useful for enabling netdata's built-in plugins.
+          '';
       };
 
       user = mkOption {
@@ -47,6 +56,7 @@ in {
 
   config = mkIf cfg.enable {
     systemd.services.netdata = {
+      path = cfg.extraPackages;
       description = "Real time performance monitoring";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
