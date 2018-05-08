From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] telnet: adding module
Date: Tue, 08 May 2018 02:30:20 +0000
Message-ID: <40160.patch.68be2412d242@nixpkgs.nixlore.dev>
In-Reply-To: <40160@nixpkgs.nixlore.dev>
References: <40160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40160/commits/68be2412d242de53b2c6aed4b58f0735ae13d89b
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/web-servers/telnet.nix | 57 +++++++++++++++++++
 3 files changed, 60 insertions(+)
 create mode 100644 nixos/modules/services/web-servers/telnet.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index cc7d86849824..ea33a55cfb84 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -307,6 +307,7 @@
       duplicati = 289;
       monetdb = 290;
       restic = 291;
+      telnetd = 292;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -582,6 +583,7 @@
       duplicati = 289;
       monetdb = 290;
       restic = 291;
+      telnetd = 292;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6c4326046ef8..0731dd335a33 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -665,6 +665,7 @@
   ./services/web-servers/nginx/gitweb.nix
   ./services/web-servers/phpfpm/default.nix
   ./services/web-servers/shellinabox.nix
+  ./services/web-servers/telnet.nix
   ./services/web-servers/tomcat.nix
   ./services/web-servers/traefik.nix
   ./services/web-servers/uwsgi.nix
diff --git a/nixos/modules/services/web-servers/telnet.nix b/nixos/modules/services/web-servers/telnet.nix
new file mode 100644
index 000000000000..ceab9dc04c1c
--- /dev/null
+++ b/nixos/modules/services/web-servers/telnet.nix
@@ -0,0 +1,57 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.telnet;
+
+in
+{
+
+  options.services.telnet = {
+
+    enable = mkOption {
+      default = false;
+      type = types.bool;
+      description = ''
+        Enable telnetd.
+      '';
+    };
+
+    port = mkOption {
+      default = 12345;
+      type = types.int;
+      description = ''
+        Port on which to listen.
+      '';
+    };
+
+  };
+
+  config = mkIf config.services.telnet.enable {
+
+    networking.firewall.allowedUDPPorts =  [ cfg.port ];
+
+    users.extraUsers.telnetd.uid = config.ids.uids.telnetd;
+    users.extraGroups.telnetd.gid = config.ids.gids.telnetd;
+
+
+    systemd.services.telnetd = {
+      description = "Telnet server";
+
+      script = "${pkgs.busybox}/bin/telnetd -p ${toString cfg.port}";
+      serviceConfig = {
+        User = "telnetd";
+        Group = "telnetd";
+        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
+        # RuntimeDirectory = [ "telnetd" ];
+      };
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+
+
+  meta.maintainers = with maintainers; [ teto ];
+
+}
+
