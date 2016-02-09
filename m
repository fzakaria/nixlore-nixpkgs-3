From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dhparams service: init
Date: Tue, 09 Feb 2016 23:29:46 +0000
Message-ID: <12912.patch.4f0a77992e45@nixpkgs.nixlore.dev>
In-Reply-To: <12912@nixpkgs.nixlore.dev>
References: <12912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12912/commits/4f0a77992e45082e0e83bae20e46dbfb559fae91
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix       |   1 +
 nixos/modules/security/dhparams.nix | 107 ++++++++++++++++++++++++++++
 2 files changed, 108 insertions(+)
 create mode 100644 nixos/modules/security/dhparams.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bd427bc679c7..1a98097ce2b1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -102,6 +102,7 @@
   ./security/audit.nix
   ./security/ca.nix
   ./security/chromium-suid-sandbox.nix
+  ./security/dhparams.nix
   ./security/duosec.nix
   ./security/grsecurity.nix
   ./security/hidepid.nix
diff --git a/nixos/modules/security/dhparams.nix b/nixos/modules/security/dhparams.nix
new file mode 100644
index 000000000000..fe4d6a37378a
--- /dev/null
+++ b/nixos/modules/security/dhparams.nix
@@ -0,0 +1,107 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.security.dhparams;
+
+  dhOptions = { ... }: {
+    options = {
+      service = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = ''
+          Name of the systemd service (without .service suffix) which uses these DH
+          parameters. If not set, parameters name would be used.
+        '';
+      };
+
+      length = mkOption {
+        type = types.int;
+        default = 2048;
+        description = "Length of generated DH parameters.";
+      };
+
+      user = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        description = "Owner of generated parameters. If not set, parameters name would be used.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "root";
+        description = "Owner group of generated parameters.";
+      };
+
+      allowKeysForGroup = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Give read permissions to the specified group to read DH parameters.";
+      };
+    };
+  };
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+    security.dhparams = {
+      directory = mkOption {
+        default = "/var/lib/dhparams";
+        type = types.str;
+        description = ''
+          Directory where generated DH parameters will be stored.
+        '';
+      };
+
+      params = mkOption {
+        default = { };
+        type = types.attrsOf (types.submodule dhOptions);
+        description = ''
+          Attribute set of DH parameters to be generated.
+        '';
+        example = {
+          nginx = { };
+          dovecot2 = {
+            user = "mail";
+            length = 1024;
+          };
+        };
+      };
+    };
+  };
+
+  ###### implementation
+  config = {
+    systemd.services =
+      let
+        svc = name: opts: nameValuePair "dhparams-${name}" {
+          description = "Generate Diffie-Hellman parameters for ${name} if they don't exist";
+          before = [ "${opts.service}.service" ];
+          wantedBy = [ "multi-user.target" ];
+          serviceConfig.Type = "oneshot";
+          path = [ pkgs.openssl ];
+          script = ''
+            mkdir -p "${cfg.directory}"
+            mkdir -pm${if opts.allowKeysForGroup then "750" else "700"} "${cfg.directory}/${name}"
+            if [ ! -e "${cfg.directory}/${name}/dh.pem" ]; then
+              openssl dhparam -out "${cfg.directory}/${name}/dh.pem" "${toString opts.length}"
+            fi
+            chown -R ${opts.user}:${opts.group} "${cfg.directory}/${name}"
+          '';
+        };
+
+        in mapAttrs' (name: val: svc name (val // {
+          service = if val.service == null then name else val.service;
+          user = if val.user == null then name else val.user;
+        })) cfg.params;
+
+    meta.maintainers = with lib.maintainers; [ abbradar ];
+  };
+
+}
