From: "Sam Griffin" <sam.griffin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Adding vpnc configuration module
Date: Sun, 31 Aug 2014 16:46:29 +0000
Message-ID: <3904.patch.0667d67c9540@nixpkgs.nixlore.dev>
In-Reply-To: <3904@nixpkgs.nixlore.dev>
References: <3904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3904/commits/0667d67c9540604738c8d5c5a5c872e70bcf2b3b
X-GitHub-Login: sfultong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/vpnc.nix | 41 +++++++++++++++++++++++++++++++++++
 nixos/modules/module-list.nix |  1 +
 2 files changed, 42 insertions(+)
 create mode 100644 nixos/modules/config/vpnc.nix

diff --git a/nixos/modules/config/vpnc.nix b/nixos/modules/config/vpnc.nix
new file mode 100644
index 000000000000..956a4c7d3fdb
--- /dev/null
+++ b/nixos/modules/config/vpnc.nix
@@ -0,0 +1,41 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.networking.vpnc;
+  mkServiceDef = name: value:
+    {
+      source = builtins.toFile "${name}.conf" value;
+      target = "vpnc/${name}.conf";
+    };
+
+in
+{
+  options = {
+    networking.vpnc = {
+      services = mkOption {
+       type = types.attrsOf types.str;
+       default = [];
+       example = {
+         test = 
+          ''
+           IPSec gateway 192.168.1.1 
+           IPSec ID someID
+           IPSec secret secretKey
+           Xauth username name
+           Xauth password pass
+          '';
+       };
+       description = 
+         ''
+           The names of cisco VPNs and their associated definitions
+         '';
+      };
+    };
+  };
+
+  config.environment.etc = mapAttrsToList mkServiceDef cfg.services;
+}
+
+
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6754c8a4f1a6..297ca0d1be44 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -21,6 +21,7 @@
   ./config/system-environment.nix
   ./config/system-path.nix
   ./config/timezone.nix
+  ./config/vpnc.nix
   ./config/unix-odbc-drivers.nix
   ./config/users-groups.nix
   ./config/zram.nix
