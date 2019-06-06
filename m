From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/mpd: enable running mpd as a normal user
Date: Thu, 06 Jun 2019 12:25:02 +0000
Message-ID: <62771.patch.ec0d7628d01e@nixpkgs.nixlore.dev>
In-Reply-To: <62771@nixpkgs.nixlore.dev>
References: <62771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62771/commits/ec0d7628d01e1b350a85ab06ba3690a724660135
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix        |  2 +-
 nixos/modules/services/audio/mpd.nix | 82 ++++++++++++++++------------
 2 files changed, 49 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 49b5076aefde..d3516feed7ee 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -112,8 +112,8 @@
   ./programs/kbdlight.nix
   ./programs/less.nix
   ./programs/light.nix
-  ./programs/mosh.nix
   ./programs/mininet.nix
+  ./programs/mosh.nix
   ./programs/mtr.nix
   ./programs/nano.nix
   ./programs/nm-applet.nix
diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
index 0df8f9688d25..2914b4588719 100644
--- a/nixos/modules/services/audio/mpd.nix
+++ b/nixos/modules/services/audio/mpd.nix
@@ -54,6 +54,14 @@ in {
         '';
       };
 
+      startSystemWide = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to run mpd as a system user (appliance mode).
+        '';
+      };
+
       musicDirectory = mkOption {
         type = with types; either path (strMatching "(http|https|nfs|smb)://.+");
         default = "${cfg.dataDir}/music";
@@ -136,6 +144,14 @@ in {
           parameter is omitted from the configuration.
         '';
       };
+
+      addBinariesToGlobalEnvironment = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to add the client and server binaries to the global environment.
+        '';
+      };
     };
 
   };
@@ -143,60 +159,58 @@ in {
 
   ###### implementation
 
-  config = mkIf cfg.enable {
-
-    systemd.sockets.mpd = mkIf cfg.startWhenNeeded {
-      description = "Music Player Daemon Socket";
-      wantedBy = [ "sockets.target" ];
-      listenStreams = [
-        "${optionalString (cfg.network.listenAddress != "any") "${cfg.network.listenAddress}:"}${toString cfg.network.port}"
-      ];
-      socketConfig = {
-        Backlog = 5;
-        KeepAlive = true;
-        PassCredentials = true;
-      };
+  config = mkIf cfg.enable (let
+    description = "Music Player Daemon Socket";
+    listenStreams = [
+      "" # we need an empty string to reset the list instead of just adding
+      "%t/mpd/socket"
+      "${optionalString (cfg.network.listenAddress != "any") "${cfg.network.listenAddress}:"}${toString cfg.network.port}"
+    ];
+    wantedBy = [ "sockets.target" ];
+  in {
+    environment.systemPackages = lib.mkIf cfg.addBinariesToGlobalEnvironment (with pkgs; [ mpc_cli mpd ]);
+
+    systemd.packages = with pkgs; [ mpd ];
+
+    systemd.sockets.mpd = mkIf cfg.startSystemWide {
+      inherit description listenStreams wantedBy;
+    };
+
+    systemd.user.sockets.mpd = mkIf (!cfg.startSystemWide) {
+      inherit description listenStreams wantedBy;
     };
 
-    systemd.tmpfiles.rules = [
+    systemd.tmpfiles.rules = lib.mkIf cfg.startSystemWide [
       "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -"
       "d '${cfg.playlistDirectory}' - ${cfg.user} ${cfg.group} - -"
     ];
 
-    systemd.services.mpd = {
-      after = [ "network.target" "sound.target" ];
-      description = "Music Player Daemon";
+    systemd.services.mpd = lib.mkIf cfg.startSystemWide {
       wantedBy = optional (!cfg.startWhenNeeded) "multi-user.target";
 
       serviceConfig = {
-        User = "${cfg.user}";
-        ExecStart = "${pkgs.mpd}/bin/mpd --no-daemon ${mpdConf}";
-        Type = "notify";
-        LimitRTPRIO = 50;
-        LimitRTTIME = "infinity";
-        ProtectSystem = true;
-        NoNewPrivileges = true;
-        ProtectKernelTunables = true;
-        ProtectControlGroups = true;
-        ProtectKernelModules = true;
-        RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX AF_NETLINK";
-        RestrictNamespaces = true;
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = [
+          ""
+          "${pkgs.mpd}/bin/mpd --no-daemon ${mpdConf}"
+        ];
       };
     };
 
-    users.users = optionalAttrs (cfg.user == name) (singleton {
+    users.users = lib.mkIf cfg.startSystemWide (optionalAttrs (cfg.user == name) (singleton {
       inherit uid;
       inherit name;
       group = cfg.group;
       extraGroups = [ "audio" ];
       description = "Music Player Daemon user";
       home = "${cfg.dataDir}";
-    });
+    }));
 
-    users.groups = optionalAttrs (cfg.group == name) (singleton {
+    users.groups = lib.mkIf cfg.startSystemWide (optionalAttrs (cfg.group == name) (singleton {
       inherit name;
       gid = gid;
-    });
-  };
+    }));
+  });
 
 }
