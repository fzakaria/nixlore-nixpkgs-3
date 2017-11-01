From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add xandikos service
Date: Wed, 01 Nov 2017 16:22:37 +0000
Message-ID: <31096.patch.810ec8e00809@nixpkgs.nixlore.dev>
In-Reply-To: <31096@nixpkgs.nixlore.dev>
References: <31096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31096/commits/810ec8e00809dc661b8337eafb1b65f76d79e843
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |   5 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/xandikos.nix  | 123 ++++++++++++++++++
 3 files changed, 129 insertions(+)
 create mode 100644 nixos/modules/services/networking/xandikos.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 14ba5a573b18..de9a1429a45f 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -308,6 +308,7 @@
       kanboard = 281;
       # pykms = 282; # DynamicUser = true
       kodi = 283;
+<<<<<<< HEAD
       restya-board = 284;
       mighttpd2 = 285;
       hass = 286;
@@ -340,6 +341,7 @@
       cockroachdb = 313;
       zoneminder = 314;
       paperless = 315;
+      xandikos = 316;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -640,6 +642,9 @@
       cockroachdb = 313;
       zoneminder = 314;
       paperless = 315;
+=======
+      xandikos = 284;
+>>>>>>> Add xandikos service
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c4ee28a95930..ace0095f7d2c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -700,6 +700,7 @@
   ./services/networking/wicd.nix
   ./services/networking/wireguard.nix
   ./services/networking/wpa_supplicant.nix
+  ./services/networking/xandikos.nix
   ./services/networking/xinetd.nix
   ./services/networking/xl2tpd.nix
   ./services/networking/xrdp.nix
diff --git a/nixos/modules/services/networking/xandikos.nix b/nixos/modules/services/networking/xandikos.nix
new file mode 100644
index 000000000000..3b9b1acfd8b6
--- /dev/null
+++ b/nixos/modules/services/networking/xandikos.nix
@@ -0,0 +1,123 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.xandikos;
+
+in
+
+{
+
+  options = {
+    services.xandikos.enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+          Enable xandikos CalDAV and CardDAV server.
+      '';
+    };
+
+    services.xandikos.directory = mkOption {
+      type = types.string;
+      default = "/var/lib/xandikos";
+      description = ''
+        Directory to serve from.
+      '';
+    };
+
+    services.xandikos.autocreate = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Automatically create necessary directories.
+      '';
+    };
+
+    services.xandikos.defaults = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Create initial calendar and address bool.
+        Implies <literal>autocreate</literal>.
+      '';
+    };
+
+    services.xandikos.port = mkOption {
+      type = types.int;
+      default = 8080;
+      description = ''
+        Port to listen on.
+      '';
+    };
+
+    services.xandikos.host = mkOption {
+      type = types.string;
+      default = "localhost";
+      description = ''
+        Binding IP address.
+      '';
+    };
+
+    services.xandikos.routeprefix = mkOption {
+      type = types.string;
+      default = "/";
+      description = ''
+        Path to Xandikos.
+        Useful when Xandikos is behind a reverse proxy.
+      '';
+    };
+
+    services.xandikos.package = mkOption {
+      type = types.package;
+      default = pkgs.xandikos;
+      description = ''
+        Xandikos package to use.
+      '';
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    users.extraUsers = singleton
+      { name = "xandikos";
+        uid = config.ids.uids.xandikos;
+        description = "xandikosuser";
+        home = "/var/lib/xandikos";
+        createHome = true;
+      };
+
+    users.extraGroups = singleton
+      { name = "xandikos";
+        gid = config.ids.gids.xandikos;
+      };
+
+    systemd.services.xandikos = {
+      description   = "A Simple Calendar and Contact Server";
+      after         = [ "network.target" ];
+      wantedBy      = [ "multi-user.target" ];
+      serviceConfig = {
+        User      = "xandikos";
+        Group     = "xandikos";
+        ExecStart =
+          concatStringsSep " "
+            ([
+              "${cfg.package}/bin/xandikos"
+              "--directory" cfg.directory
+              "--autocreate" cfg.autocreate
+            ]
+            ++ (if cfg.defaults then "--defaults" else "")
+            ++ [
+              "--port" cfg.port
+              "--listen_address" cfg.host
+              "--route-prefix" cfg.routeprefix
+            ]);
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ matthiasbeyer ];
+}
