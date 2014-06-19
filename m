From: "Chris Farmiloe" <chrisfarms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Add new option 'linkJournal' to control the mode by which the container's journal is linked with the host. Setting this to 'guest' keeps the journal data in the container's filesystem while still being able to montior the container via 'journalctl -M <containername>' on the host. While setting to 'host' can give you a single collection of journals in /var/log/journal on the host.
Date: Thu, 19 Jun 2014 20:45:58 +0000
Message-ID: <3021.patch.29c0000351c5@nixpkgs.nixlore.dev>
In-Reply-To: <3021@nixpkgs.nixlore.dev>
References: <3021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3021/commits/29c0000351c59ccbb52954d2865c521f06338dff
X-GitHub-Login: chrisfarms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers.nix | 74 ++++++++++++++-------
 1 file changed, 51 insertions(+), 23 deletions(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index e3a5658bf1a5..b3cfa9eccf57 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -165,6 +165,29 @@ in
               '';
             };
 
+            linkJournal = mkOption {
+              type = types.enum [ "auto" "host" "guest" "no" ];
+              default = "auto";
+              description = ''
+                Control whether the container's journal shall be made 
+				visible to the host to allow viewing the container's 
+				journal files from the host (but not vice versa). 
+				Takes one of "no", "host", "guest", "auto". If "no", 
+				the journal is not linked. If "host", the journal files 
+				are stored on the host file system (beneath /var/log/journal/machine-id) 
+				and the subdirectory is bind-mounted into the container 
+				at the same location. If "guest", the journal files are 
+				stored on the guest file system (beneath /var/log/journal/machine-id) 
+				and the subdirectory is symlinked into the host at the 
+				same location. If "auto" (the default), and the subdirectory of 
+				/var/log/journal/machine-id exists, it will be bind mounted 
+				into the container. If the subdirectory does not exist, no 
+				linking is performed. Effectively, booting a container once 
+				with "guest" or "host" will link the journal persistently 
+				if further on the default of "auto" is used.
+              '';
+            };
+
           };
 
           config = mkMerge
@@ -268,6 +291,7 @@ in
             exec ${config.systemd.package}/bin/systemd-nspawn \
               --keep-unit \
               -M "$INSTANCE" -D "$root" $extraFlags \
+			  --link-journal=''${LINK_JOURNAL:-auto} \
               --bind-ro=/nix/store \
               --bind-ro=/nix/var/nix/db \
               --bind-ro=/nix/var/nix/daemon-socket \
@@ -349,29 +373,33 @@ in
       ''
       SYSTEM_PATH=${cfg.path}
       '' 
-        + (optionalString ( cfg.privateNetwork 
-                         || cfg.localAddress!=null
-                         || cfg.hostAddress!=null
-                         || cfg.macvlanInterface!=null)
-          ''
-          PRIVATE_NETWORK=1
-          '')
-        + (optionalString (cfg.hostAddress != null) 
-          ''
-          HOST_ADDRESS=${cfg.hostAddress}
-          '')
-        + (optionalString (cfg.localAddress != null) 
-          ''
-          LOCAL_ADDRESS=${cfg.localAddress}
-          '')
-        + (optionalString (cfg.macvlanInterface != null) 
-          ''
-          MACVLANS=${cfg.macvlanInterface}
-          '')
-        + (optionalString (cfg.macvlanAddress != null) 
-          ''
-          MACVLAN_ADDRESS=${cfg.macvlanAddress}/${toString cfg.macvlanPrefixLength}
-          '');
+      + (optionalString ( cfg.privateNetwork 
+                       || cfg.localAddress!=null
+                       || cfg.hostAddress!=null
+                       || cfg.macvlanInterface!=null)
+        ''
+        PRIVATE_NETWORK=1
+        '')
+      + (optionalString (cfg.hostAddress != null) 
+        ''
+        HOST_ADDRESS=${cfg.hostAddress}
+        '')
+      + (optionalString (cfg.localAddress != null) 
+        ''
+        LOCAL_ADDRESS=${cfg.localAddress}
+        '')
+      + (optionalString (cfg.macvlanInterface != null) 
+        ''
+        MACVLANS=${cfg.macvlanInterface}
+        '')
+      + (optionalString (cfg.macvlanAddress != null) 
+        ''
+        MACVLAN_ADDRESS=${cfg.macvlanAddress}/${toString cfg.macvlanPrefixLength}
+        '')
+      + (optionalString (cfg.linkJournal != null) 
+        ''
+        LINK_JOURNAL=${cfg.linkJournal}
+        '');
     }) config.containers;
 
     # Generate /etc/hosts entries for the containers.
