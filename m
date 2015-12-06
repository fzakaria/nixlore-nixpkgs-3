From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhparams module: Generate Diffie-Hellman parameters
Date: Sun, 06 Dec 2015 15:53:52 +0000
Message-ID: <11505.patch.c3db5a52a62e@nixpkgs.nixlore.dev>
In-Reply-To: <11505@nixpkgs.nixlore.dev>
References: <11505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11505/commits/c3db5a52a62e394a30a798fa8860021733553b93
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This new module generates Diffie-Hellman parameters for TLS-enabled
services by leveraging `environment.etc`. The parameters file is stored
in the Nix store and is parametrized with both the hostname, hostid and
path to prevent using the same set of parameters on all NixOS hosts.
Parameters will still be cached on a host/path basis in the Nix store,
so they won't be regenerated on rebuilds.

Example:

  security.dhparams = {
    "nginx/dhparam.pem" = { };
    "ssl/dhparam-2048.pem".bits = 2048;
  };
---
 nixos/modules/module-list.nix       |  1 +
 nixos/modules/security/dhparams.nix | 52 +++++++++++++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 nixos/modules/security/dhparams.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a8cf38f1c8fe..7eec7c1186b6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -83,6 +83,7 @@
   ./security/apparmor.nix
   ./security/apparmor-suid.nix
   ./security/ca.nix
+  ./security/dhparams.nix
   ./security/duosec.nix
   ./security/grsecurity.nix
   ./security/pam.nix
diff --git a/nixos/modules/security/dhparams.nix b/nixos/modules/security/dhparams.nix
new file mode 100644
index 000000000000..b890641cf1ba
--- /dev/null
+++ b/nixos/modules/security/dhparams.nix
@@ -0,0 +1,52 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.security.dhparams;
+
+  idString = "${config.networking.hostName}-${toString config.networking.hostId}";
+
+  inherit (pkgs) openssl;
+
+  dhparamOpts = { ... }: {
+    options = {
+      bits = mkOption {
+        type = types.int;
+        default = 4096;
+        description = "Number of bits for Diffie-Hellman parameters length";
+      };
+    };
+  };
+
+in
+
+{
+
+  options = {
+    security.dhparams = mkOption {
+      default = { };
+      type = types.loaOf types.optionSet;
+      description = ''
+        Attribute set or list of paths relative to /etc to place Diffie-Hellman
+        parameters that should be generated. Defaults to 4096 bits.
+      '';
+      options = [ dhparamOpts ];
+      example = {
+        "nginx/dhparam.pem".bits = 4096;
+        "prosody/dhparam.pem" = {};
+      };
+    };
+  };
+
+  config = {
+    environment.etc = flip mapAttrs' cfg (path: data: nameValuePair
+      (path)
+      ({ source = pkgs.runCommand "dhparam-${idString}-${replaceStrings ["/"] ["-"] path}" {}
+           "${openssl}/bin/openssl dhparam -out $out ${toString data.bits}";
+      })
+    );
+  };
+
+}
