From: "Marti Serra" <marti.serra.coscollano@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Added user and group mldonkey to modules/misc/ids.nix with uid and gid 194 and added modules/services/torrent/mldonkey.nix to run mldonkey as a daemon.
Date: Sun, 03 May 2015 13:27:45 +0000
Message-ID: <7674.patch.c6f146b26540@nixpkgs.nixlore.dev>
In-Reply-To: <7674@nixpkgs.nixlore.dev>
References: <7674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7674/commits/c6f146b265406d86d6659bf43a56d4f1f4c3c88f
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                  |  2 +
 nixos/modules/services/torrent/mldonkey.nix | 74 +++++++++++++++++++++
 2 files changed, 76 insertions(+)
 create mode 100644 nixos/modules/services/torrent/mldonkey.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 0319c5688fbf..0e90a11315ac 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -217,6 +217,7 @@
       lambdabot = 191;
       asterisk = 192;
       plex = 193;
+      mldonkey = 194;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -411,6 +412,7 @@
       lambdabot = 191;
       #asterisk = 192; # unused
       plex = 193;
+      mldonkey = 194;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/services/torrent/mldonkey.nix b/nixos/modules/services/torrent/mldonkey.nix
new file mode 100644
index 000000000000..c3ef2e7b05a1
--- /dev/null
+++ b/nixos/modules/services/torrent/mldonkey.nix
@@ -0,0 +1,74 @@
+ # Module to run mldonkey as a daemon
+ 
+ { config, lib, pkgs, ... }:
+ 
+ with lib;
+ 
+ let
+  cfg = config.services.mldonkey;
+ in
+ {
+    ###### interface
+    
+    options = {
+      services.mldonkey = {
+      
+        enable = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            If enabled, run mldonkey, a multi-platform multi-network 
+            peer-to-peer client, as a daemon.
+            
+            Mldonkey daemon can be controlled via telnet ( 127.0.0.1:4000 
+            by default), the WebUI (127.0.0.1:4080 by default) or via an 
+            external GUI.
+        '';
+        };
+               
+        allowedIps = mkOption {
+          type = types.str;
+          default = "127.0.0.1";
+          description = "IPs allowed to control the mldonkey daemon";
+        };
+        
+        logToSyslog = mkOption {
+          type = types.str;
+          default = "true";
+          description = "Wether or not mldonkey should log to syslog.";
+        };
+        
+      };
+    };
+    
+     ###### implementation
+    
+    config = mkIf cfg.enable {
+    
+      environment.systemPackages = [ pkgs.ocamlPackages.mldonkey ];
+    
+      users.extraUsers.mldonkey = {
+        description     = "MLDonkey daemon user";
+        home            = "/var/lib/mldonkey/";
+        createHome      = true;
+        group           = "mldonkey";
+        uid             = config.ids.uids.mldonkey;
+      };
+      
+      users.extraGroups.mldonkey.gid = config.ids.gids.mldonkey;
+      
+      systemd.services.mldonkeyd = {
+        description     = "MLDonkey Daemon";
+        after           = [ "local-fs.target" "network.target" ];
+        wantedBy        = [ "multi-user.target" ];
+        
+       serviceConfig = {
+          User          = "mldonkey";
+          Group         = "mldonkey";
+          Type          = "forking";
+          ExecStart     = "${pkgs.ocamlPackages.mldonkey}/bin/mlnet -log_to_syslog ${cfg.logToSyslog} -allowed_ips \" ${cfg.allowedIps}\"";
+          Restart       = "always";
+        };
+      };
+    };
+ }
