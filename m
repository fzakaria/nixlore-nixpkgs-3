From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/consul: fix on containers
Date: Thu, 12 Feb 2015 18:16:05 +0000
Message-ID: <6316.patch.19ac793fca3b@nixpkgs.nixlore.dev>
In-Reply-To: <6316@nixpkgs.nixlore.dev>
References: <6316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6316/commits/19ac793fca3b6d26e6bbb9f2487b2d8470fc6201
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do not depend on network devices, containers do not have them
---
 nixos/modules/services/networking/consul.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index b2d5854fbc0c..72c54bc7c39f 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -15,9 +15,6 @@ let
   configFiles = [ "/etc/consul.json" "/etc/consul-addrs.json" ]
     ++ cfg.extraConfigFiles;
 
-  devices = attrValues (filterAttrs (_: i: i != null) cfg.interface);
-  systemdDevices = flip map devices
-    (i: "sys-subsystem-net-devices-${utils.escapeSystemdPath i}.device");
 in
 {
   options = {
@@ -140,8 +137,7 @@ in
 
     systemd.services.consul = {
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ] ++ systemdDevices;
-      bindsTo = systemdDevices;
+      after = [ "network.target" ];
       restartTriggers = [ config.environment.etc."consul.json".source ];
 
       serviceConfig = {
