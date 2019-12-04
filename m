From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nnn: 2.8.0 -> 2.8.1
Date: Wed, 04 Dec 2019 10:51:22 +0000
Message-ID: <74971.patch.0ab379fac2f9@nixpkgs.nixlore.dev>
In-Reply-To: <74971@nixpkgs.nixlore.dev>
References: <74971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74971/commits/0ab379fac2f9a43eb0fbbeb51698cd1d27b7f388
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ca.crt                                       |   5 +
 ca.key                                       |   4 +
 nixos/modules/services/networking/nebula.nix | 154 +++++++++++++++++++
 pkgs/applications/misc/nnn/default.nix       |   4 +-
 pkgs/development/compilers/v/default.nix     |   0
 5 files changed, 165 insertions(+), 2 deletions(-)
 create mode 100644 ca.crt
 create mode 100644 ca.key
 create mode 100644 nixos/modules/services/networking/nebula.nix
 create mode 100644 pkgs/development/compilers/v/default.nix

diff --git a/ca.crt b/ca.crt
new file mode 100644
index 000000000000..311398bb8ec6
--- /dev/null
+++ b/ca.crt
@@ -0,0 +1,5 @@
+-----BEGIN NEBULA CERTIFICATE-----
+CjgKBk5ldyBDQSiI2Z/vBTCIwKT+BTogskYd6BYcDH2KjrH4guLPfTU9VELagKzW
+eqRGe4qZU7BAARJANbM3xx07mxQnMrwYdjcd9hPFMDTwxLJni0fYMrYH6JtWkI9/
+me0gqruef4hq0ipzfJRJ/ePE9CLS2gtmwDOTCw==
+-----END NEBULA CERTIFICATE-----
diff --git a/ca.key b/ca.key
new file mode 100644
index 000000000000..e89651d93b1e
--- /dev/null
+++ b/ca.key
@@ -0,0 +1,4 @@
+-----BEGIN NEBULA ED25519 PRIVATE KEY-----
+49UBfYRhBd1UQedoh2HLN0ii+2RDVf+y3hNAuoZodLOyRh3oFhwMfYqOsfiC4s99
+NT1UQtqArNZ6pEZ7iplTsA==
+-----END NEBULA ED25519 PRIVATE KEY-----
diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
new file mode 100644
index 000000000000..481aeeb2d5cb
--- /dev/null
+++ b/nixos/modules/services/networking/nebula.nix
@@ -0,0 +1,154 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let cfg = config.services.syncthing;
+in {
+  ###### interface
+
+  options.services.nebula = {
+    enable = mkEnableOption "nebula - a scalable overlay networking tool";
+
+    lighthouse = mkEnableOption "lighthouse functionality";
+
+    nodes = mkOption {
+      example = {
+        lighthouse1 = { ip = "192.168.100.1/24"; };
+        laptop = {
+          ip = "192.168.100.2/24";
+          groups = [ "laptop" "home" "ssh" ];
+        };
+        server1 = {
+          ip = "192.168.100.9/24";
+          groups = [ "servers" ];
+        };
+      };
+    };
+
+    config = mkOption {
+      type = types.attrs;
+      description = "TODO";
+    };
+
+    #   config = let
+    #     pki = {
+    #       options = {
+    #         ca = mkOption {
+    #           type = types.path;
+    #           example = /etc/nebula/ca.crt;
+    #         };
+    #         cert = mkOption {
+    #           type = types.path;
+    #           example = /etc/nebula/host.crt;
+    #         };
+    #         key = mkOption {
+    #           type = types.path;
+    #           example = /etc/nebula/host.key;
+    #         };
+    #         blacklist = mkOption {
+    #           default = [ ];
+    #           type = with types; listOf str;
+    #           example = [
+    #             "c99d4e650533b92061b09918e838a5a0a6aaee21eed1d12fd937682865936c72"
+    #           ];
+    #         };
+    #       };
+    #     };
+    #     lighthouse = {
+    #       options = {
+    #         am_lighthouse = mkOption {
+    #           default = false;
+    #           type = types.bool;
+    #         };
+    #         serve_dns = mkOption {
+    #           default = false;
+    #           type = types.bool;
+    #         };
+    #         interval = mkOption {
+    #           default = 60;
+    #           types = types.int;
+    #         };
+    #         hosts = mkOption {
+    #           default = [ ];
+    #           type = with types; listOf str;
+    #         };
+    #       };
+    #     };
+    #     listen = {
+    #       options = {
+    #         host = mkOption {
+    #           default = "0.0.0.0";
+    #           type = types.str;
+    #         };
+    #         port = mkOption {
+    #           default = 4242;
+    #           type = types.port;
+    #         };
+    #         batch = mkOption {
+    #           default = 64;
+    #           types = types.int;
+    #         };
+    #         read_buffer = mkOption {
+    #           default = 10 * 1024 * 1024; # 10 Mb
+    #           type = types.int;
+    #         };
+    #         write_buffer = mkOption {
+    #           default = 10 * 1024 * 1024; # 10 Mb
+    #           type = types.int;
+    #         };
+    #       };
+    #     };
+    #   in mkOption {
+    #     type = types.submodule {
+    #       options = {
+    #         pki = mkOption {
+    #           type = types.submodule pki;
+    #           description = "Defines the location of credentials for this node.";
+    #         };
+    #         static_host_map = mkOption {
+    #           type = with types; attrsOf (listOf str);
+    #           example = { "192.168.100.1" = [ "100.64.22.11:4242" ]; };
+    #         };
+    #         lighthouse = mkOption {
+    #           type = types.submodule lighthouse;
+    #           description = "TODO";
+    #         };
+    #         listen = mkOption {
+    #           type = types.submodule listen;
+    #           description = "TODO";
+    #         };
+    #         punchy = mkOption {
+    #           default = true;
+    #           type = types.bool;
+    #         };
+    #       };
+    #     };
+    #     description = "Contents of config.yml";
+    #   };
+
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+    assertions = [{
+      assertion = cfg.config.lighthouse.am_lighthouse
+        -> cfg.config.lighthouse.hosts == [ ];
+      message = "TODO";
+    }];
+
+    systemd.packages = [ pkgs.nebula ];
+
+    systemd.services.nebula = mkIf cfg.systemService {
+      description = "Nebula service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Restart = "on-failure";
+        ExecStart = ''
+          ${pkgs.nebula}/bin/nebula -config ${configPath}
+        '';
+      };
+    };
+  };
+}
diff --git a/pkgs/applications/misc/nnn/default.nix b/pkgs/applications/misc/nnn/default.nix
index f36ec830d01a..525350f55ab4 100644
--- a/pkgs/applications/misc/nnn/default.nix
+++ b/pkgs/applications/misc/nnn/default.nix
@@ -4,13 +4,13 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   pname = "nnn";
-  version = "2.8";
+  version = "2.8.1";
 
   src = fetchFromGitHub {
     owner = "jarun";
     repo = pname;
     rev = "v${version}";
-    sha256 = "05c7symzy43mc3gdq9qxnwqxgf0rims4fsc30y99pcx40zb405pk";
+    sha256 = "0h7j0wcpwwd2fibggr1nwkqpvhv2i1qnk54c4x6hixx31yidy2l0";
   };
 
   configFile = optionalString (conf != null) (builtins.toFile "nnn.h" conf);
diff --git a/pkgs/development/compilers/v/default.nix b/pkgs/development/compilers/v/default.nix
new file mode 100644
index 000000000000..e69de29bb2d1
