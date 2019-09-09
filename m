From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/podman: support configuring registries and policy
Date: Mon, 09 Sep 2019 07:41:05 +0000
Message-ID: <68343.patch.b2b329825955@nixpkgs.nixlore.dev>
In-Reply-To: <68343@nixpkgs.nixlore.dev>
References: <68343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68343/commits/b2b329825955665abbc0035767af4c7ef1974f08
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix     |  1 +
 nixos/modules/programs/podman.nix | 97 +++++++++++++++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 nixos/modules/programs/podman.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 56c44a43c6e3..22f09fa6d736 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -118,6 +118,7 @@
   ./programs/npm.nix
   ./programs/oblogout.nix
   ./programs/plotinus.nix
+  ./programs/podman.nix
   ./programs/qt5ct.nix
   ./programs/screen.nix
   ./programs/sedutil.nix
diff --git a/nixos/modules/programs/podman.nix b/nixos/modules/programs/podman.nix
new file mode 100644
index 000000000000..175b80ed488d
--- /dev/null
+++ b/nixos/modules/programs/podman.nix
@@ -0,0 +1,97 @@
+{ config, pkgs, lib, ... }:
+
+let
+  cfg = config.programs.podman;
+
+  surroundEachWith = str: list:
+    map (e: str + (toString e) + str) list;
+
+  registriesConf = let
+    registryList = list:
+      "registries = [" + (lib.concatStringsSep ", " (surroundEachWith "'" list)) + "]";
+  in lib.concatStringsSep "\n" (lib.mapAttrsToList (type: registries: ''
+    [registries.${type}]
+    ${registryList registries}
+  '') { inherit (cfg.registries) block insecure search; });
+
+in {
+  ###### interface
+
+  options = {
+    programs.podman = with lib; {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whenever to configure <command>podman</command> system-wide.";
+      };
+
+      installSystemWide = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Install packages system-wide.";
+      };
+
+      registries = {
+        search = mkOption {
+          type = types.listOf types.str;
+          default = [ "docker.io" "quay.io" ];
+          description = ''
+            List of repositories to search.
+          '';
+        };
+
+        insecure = mkOption {
+          default = [ ];
+          type = types.listOf types.str;
+          description = ''
+            List of insecure repositories.
+          '';
+        };
+
+        block = mkOption {
+          default = [ ];
+          type = types.listOf types.str;
+          description = ''
+            List of blocked repositories.
+          '';
+        };
+      };
+
+      policy = mkOption {
+        default = {
+          default = [ { type = "reject"; }];
+        };
+        type = types.attrs;
+        example = literalExample ''
+        {
+          default = [ { type = "insecureAcceptAnything"; } ];
+          transports = {
+            docker-daemon = {
+              "" = [ { type = "insecureAcceptAnything"; } ];
+            };
+          };
+        }
+        '';
+        description = ''
+          Signature verification policy file
+          </para>
+          <para>
+          The default will simply reject everything.
+        '';
+      };
+    };
+  };
+
+  ###### implementation
+
+  config = lib.mkIf cfg.enable {
+    environment = {
+      etc."containers/registries.conf".text = registriesConf;
+      etc."containers/policy.json".text = builtins.toJSON cfg.policy;
+
+      systemPackages = lib.mkIf cfg.installSystemWide
+        (with pkgs; [ buildah fuse-overlayfs podman runc slirp4netns ]);
+    };
+  };
+}
