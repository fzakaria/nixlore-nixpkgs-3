From: "Jinjing Wang" <nfjinjing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moesocks service: init at 1.0.0.40
Date: Fri, 22 Jan 2016 10:23:01 +0000
Message-ID: <12537.patch.6813535581ee@nixpkgs.nixlore.dev>
In-Reply-To: <12537@nixpkgs.nixlore.dev>
References: <12537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12537/commits/6813535581ee15078ca21d7fef8085278f153c14
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                    |   2 +
 .../modules/services/networking/moesocks.nix  | 175 ++++++++++++++++++
 2 files changed, 177 insertions(+)
 create mode 100644 nixos/modules/services/networking/moesocks.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 064b4cbc4b33..82ddace24204 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -248,6 +248,7 @@
       matrix-synapse = 224;
       rspamd = 225;
       rmilter = 226;
+      moesocks = 227;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -473,6 +474,7 @@
       matrix-synapse = 224;
       rspamd = 225;
       rmilter = 226;
+      #moesocks = 227; #unused
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/services/networking/moesocks.nix b/nixos/modules/services/networking/moesocks.nix
new file mode 100644
index 000000000000..e1af4aa4bde2
--- /dev/null
+++ b/nixos/modules/services/networking/moesocks.nix
@@ -0,0 +1,175 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.moesocks;
+  configFile = pkgs.writeText "moesocks.json" (builtins.toJSON cfg);
+  localIPs =
+    [
+      "0.0.0.0/8"
+      "10.0.0.0/8"
+      "100.64.0.0/10"
+      "127.0.0.0/8"
+      "169.254.0.0/16"
+      "172.16.0.0/12"
+      "192.0.0.0/24"
+      "192.0.2.0/24"
+      "192.88.99.0/24"
+      "192.168.0.0/16"
+      "198.18.0.0/15"
+      "198.51.100.0/24"
+      "203.0.113.0/24"
+      "224.0.0.0/4"
+      "240.0.0.0/4"
+      "255.255.255.255/32"
+      "::/128"
+      "::1/128"
+      "::ffff:0:0/96,"
+      "100::/64"
+      "64:ff9b::/96"
+      "2001::/32"
+      "2001:10::/28"
+      "2001:20::/28"
+      "2001:db8::/32"
+      "2002::/16"
+      "fc00::/7"
+      "fe80::/10"
+      "ff00::/8"
+    ];
+in
+
+{
+  options = {
+    services.moesocks = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to run the moesocks SOCKS5 proxy";
+      };
+
+      verbose = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Turn on logging";
+      };
+
+      role = mkOption {
+        type = types.str;
+        default = "local";
+        description = "Tell moesocks to run as local or remote";
+      };
+
+      tcp = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        example = [ "5300:8.8.8.8:53" ];
+        description =
+          ''
+            Specify that the given TCP port on the local(client)
+            host is to be forwarded to the given host and port on
+            the remote side.
+          '';
+      };
+
+      udp = mkOption {
+        type = types.listOf types.str;
+        default = [];
+        example = [ "5300:8.8.8.8:53" ];
+        description =
+          ''
+
+            host is to be forwarded to the given host and port on
+            the remote side.
+          '';
+      };
+
+      disableSOCKS5 = mkOption {
+        type = types.bool;
+        default = false;
+        description =
+          ''
+            Do not start a SOCKS5 server on local. It can be
+            useful to run moesocks only as a secure tunnel
+          '';
+      };
+
+      forbiddenIP = mkOption {
+        type = types.listOf types.str;
+        default = localIPs;
+        description = "IP list declared invalid as destinations";
+      };
+
+      remote = mkOption {
+        type = types.str;
+        default = "::";
+        description = "remote address";
+      };
+
+      remotePort = mkOption {
+        type = types.int;
+        default = 8388;
+        description = "remote port";
+      };
+
+      local = mkOption {
+        type = types.str;
+        # Default to listening on an IPv6 localhost address since otherwise
+        # initial start of moesocks will mysteriously fail.
+        default = "::1";
+        description = "local address";
+      };
+
+      localPort = mkOption {
+        type = types.int;
+        default = 1080;
+        description = "local port";
+      };
+
+      timeout = mkOption {
+        type = types.int;
+        default = 3600;
+        description = "timeout connection in seconds";
+      };
+
+      password = mkOption {
+        type = types.str;
+        default = "birthday!";
+        description = "password";
+      };
+
+      method = mkOption {
+        type = types.str;
+        default = "aes-256-cfb";
+        description = "encryption method";
+      };
+
+      fastOpen = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Use TCP_FASTOPEN, requires Linux 3.7+";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.extraUsers = singleton {
+      name = "moesocks";
+      uid = config.ids.uids.moesocks;
+      description = "moesocks user";
+    };
+
+    systemd.services.moesocks = {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      description = "moesocks SOCKS5 proxy server";
+      serviceConfig = {
+        User = "moesocks";
+        ExecStart =
+      ''
+       ${pkgs.haskellPackages.moesocks}/bin/moesocks ${optionalString (cfg.verbose) "-v"} -r ${cfg.role} ${optionalString (cfg.tcp != []) "-T ${concatStringsSep " " cfg.tcp}"} ${optionalString (cfg.udp != []) "-U ${concatStringsSep " " cfg.udp}"} ${optionalString (cfg.disableSOCKS5) "--disable-socks5"} -c ${configFile}
+      '';
+      };
+    };
+  };
+}
