From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/55] vms module: actually start virtfs-proxy-helper's
Date: Sat, 10 Feb 2018 22:15:42 +0000
Message-ID: <34823.patch.2877609df584@nixpkgs.nixlore.dev>
In-Reply-To: <34823@nixpkgs.nixlore.dev>
References: <34823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34823/commits/2877609df58406f2837eaef02891edbde3261264
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vms.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/vms.nix b/nixos/modules/virtualisation/vms.nix
index 44ab28afbe9c..e7b1e8437a79 100644
--- a/nixos/modules/virtualisation/vms.nix
+++ b/nixos/modules/virtualisation/vms.nix
@@ -387,12 +387,14 @@ in
                 --nodaemon
             '';
         }) (attrNames cfg.machines.${name}.shared));
+      proxyUnitsServices = name:
+        map (x: "${x}.service") (attrNames (proxyUnits name));
       unit = name: {
         description = "VM '${name}'";
         preStart = setupVM name;
         script = "exec ${qemuCommand name}";
-        requires = [ "vm-${name}-netdev.service" ] ++ (attrNames (proxyUnits name));
-        after = [ "vm-${name}-netdev.service" ] ++ (attrNames (proxyUnits name));
+        requires = [ "vm-${name}-netdev.service" ] ++ (proxyUnitsServices name);
+        after = [ "vm-${name}-netdev.service" ] ++ (proxyUnitsServices name);
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           User = "vm-${name}";
