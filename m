From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doas: add module
Date: Sat, 02 Jul 2016 19:12:29 +0000
Message-ID: <16667.patch.6967b81a45ff@nixpkgs.nixlore.dev>
In-Reply-To: <16667@nixpkgs.nixlore.dev>
References: <16667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16667/commits/6967b81a45ffe96cd1cc9210961ad22295ed839f
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/opendoas.nix | 67 +++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 nixos/modules/security/opendoas.nix

diff --git a/nixos/modules/security/opendoas.nix b/nixos/modules/security/opendoas.nix
new file mode 100644
index 000000000000..2914aa00f4ab
--- /dev/null
+++ b/nixos/modules/security/opendoas.nix
@@ -0,0 +1,67 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.security.opendoas;
+
+  inherit (pkgs) opendoas;
+
+in
+
+{
+
+  ###### interface
+
+  options = {
+
+    security.opendoas.enable = mkOption {
+      type = types.bool;
+      default = true;
+      description =
+        ''
+          Whether to enable the <command>doas</command> command, which
+          allows non-root users to execute commands as root.
+        '';
+    };
+
+    security.opendoas.configFile = mkOption {
+      type = types.lines;
+      # Note: if syntax errors are detected in this file, the NixOS
+      # configuration will fail to build.
+      description =
+        ''
+          This string contains the contents of the
+          <filename>doas.conf</filename> file.
+        '';
+    };
+
+    security.opendoas.extraConfig = mkOption {
+      type = types.lines;
+      default = "";
+      description = ''
+        Extra configuration text appended to <filename>doas.conf</filename>.
+      '';
+    };
+  };
+
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+
+    security.opendoas.configFile =
+      ''
+        # Don't edit this file. Set the NixOS options ‘security.opendoas.configFile’
+        # or ‘security.opendoas.extraConfig’ instead.
+
+        ${cfg.extraConfig}
+      '';
+
+    security.setuidPrograms = [ "doas" ];
+
+    environment.systemPackages = [ opendoas ];
+  };
+
+}
