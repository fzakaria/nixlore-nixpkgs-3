From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lighttpd: do not start as root
Date: Thu, 24 May 2018 10:05:22 +0000
Message-ID: <41017.patch.76cc9e67a776@nixpkgs.nixlore.dev>
In-Reply-To: <41017@nixpkgs.nixlore.dev>
References: <41017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41017/commits/76cc9e67a7765dac13aa4409d906f2c8d0db3461
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-servers/lighttpd/default.nix  | 10 +++++++---
 .../services/web-servers/lighttpd/inginious.nix        |  5 -----
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/web-servers/lighttpd/default.nix b/nixos/modules/services/web-servers/lighttpd/default.nix
index d23e810dcc62..f82acec3e58a 100644
--- a/nixos/modules/services/web-servers/lighttpd/default.nix
+++ b/nixos/modules/services/web-servers/lighttpd/default.nix
@@ -74,8 +74,6 @@ let
     pkgs.writeText "lighttpd.conf" ''
       server.document-root = "${cfg.document-root}"
       server.port = ${toString cfg.port}
-      server.username = "lighttpd"
-      server.groupname = "lighttpd"
 
       # As for why all modules are loaded here, instead of having small
       # server.modules += () entries in each sub-service extraConfig snippet,
@@ -240,7 +238,13 @@ in
       description = "Lighttpd Web Server";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      serviceConfig.ExecStart = "${pkgs.lighttpd}/sbin/lighttpd -D -f ${configFile}";
+      serviceConfig = {
+        RuntimeDirectory = "lighttpd";
+        User = "lighttpd";
+        Group = "lighttpd";
+        ExecStart = "${pkgs.lighttpd}/sbin/lighttpd -D -f ${configFile}";
+        AmbientCapabilities = if (cfg.port < 1024) then "cap_net_bind_service" else "";
+      };
       # SIGINT => graceful shutdown
       serviceConfig.KillSignal = "SIGINT";
     };
diff --git a/nixos/modules/services/web-servers/lighttpd/inginious.nix b/nixos/modules/services/web-servers/lighttpd/inginious.nix
index 8c813d116a52..0d0ade1fd868 100644
--- a/nixos/modules/services/web-servers/lighttpd/inginious.nix
+++ b/nixos/modules/services/web-servers/lighttpd/inginious.nix
@@ -249,11 +249,6 @@ in
           }
         '';
 
-        systemd.services.lighttpd.preStart = ''
-          mkdir -p /run/lighttpd
-          chown lighttpd.lighttpd /run/lighttpd
-        '';
-
         systemd.services.lighttpd.wants = [ "mongodb.service" "docker.service" ];
         systemd.services.lighttpd.after = [ "mongodb.service" "docker.service" ];
       }
