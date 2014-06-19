From: "Chris Farmiloe" <chrisfarms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] allow setting of additional container capabilities via 'grantCapabilities' option. This enables you to run more priviledges containers for example those that must access other /dev items
Date: Thu, 19 Jun 2014 20:45:59 +0000
Message-ID: <3021.patch.7f8d0a239fcc@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021/commits/7f8d0a239fcc5e08b9be9d67673396d135c0a03a
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index b3cfa9eccf57..5617ae06274a 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -188,6 +188,15 @@ in
               '';
             };
 
+            grantCapabilities = mkOption {
+              type = types.listOf types.str;
+              default = [];
+			  example = [ "CAP_MKNOD" ];
+              description = ''
+				List of additional capabilities to grant the container.
+              '';
+            };
+
           };
 
           config = mkMerge
@@ -280,6 +289,10 @@ in
               extraFlags+=" --network-macvlan=$iface"
             done
 
+			if [ -n "$GRANT_CAPS" ]; then
+			  extraFlags+=" --capability=$GRANT_CAPS"
+			fi
+
             # If the host is 64-bit and the container is 32-bit, add a
             # --personality flag.
             '' + optionalString (config.nixpkgs.system == "x86_64-linux") ''
@@ -399,6 +412,10 @@ in
       + (optionalString (cfg.linkJournal != null) 
         ''
         LINK_JOURNAL=${cfg.linkJournal}
+        '')
+      + (optionalString (length cfg.grantCapabilities > 0) 
+        ''
+        GRANT_CAPS=${concatStringsSep "," cfg.grantCapabilities}
         '');
     }) config.containers;
 
