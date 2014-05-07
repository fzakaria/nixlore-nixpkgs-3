From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] Revert "Fix generation of synergy-{client,server} when disabled"
Date: Wed, 07 May 2014 22:07:16 +0000
Message-ID: <2563.patch.431862b25956@nixpkgs.nixlore.dev>
In-Reply-To: <2563@nixpkgs.nixlore.dev>
References: <2563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2563/commits/431862b259568f506191b3580ffdb36012366f05
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 1ebb6f403c84beca3b70ed04c69ec162e8f63652 this is no longer needed.

This reverts commit 9ae3654fd6d6b797b9ed34e8c42989a3957cc7c4.
---
 nixos/modules/services/misc/synergy.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
index 5338b25715c8..ec8ff426f0a6 100644
--- a/nixos/modules/services/misc/synergy.nix
+++ b/nixos/modules/services/misc/synergy.nix
@@ -83,8 +83,7 @@ in
 
   config = {
 
-    systemd.services."synergy-client" = {
-      enable = cfgC.enable;
+    systemd.services."synergy-client" = mkIf cfgC.enable {
       after = [ "network.target" ];
       description = "Synergy client";
       wantedBy = optional cfgC.autoStart "multi-user.target";
@@ -92,8 +91,7 @@ in
       serviceConfig.ExecStart = ''${pkgs.synergy}/bin/synergyc -f ${optionalString (cfgC.screenName != "") "-n ${cfgC.screenName}"} ${cfgC.serverAddress}'';
     };
 
-    systemd.services."synergy-server" = {
-      enable = cfgS.enable;
+    systemd.services."synergy-server" = mkIf cfgS.enable {
       after = [ "network.target" ];
       description = "Synergy server";
       wantedBy = optional cfgS.autoStart "multi-user.target";
