From: "Maxine E. Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] module/dell-command-configure: init
Date: Fri, 10 Apr 2020 18:45:02 +0000
Message-ID: <84926.patch.1a15216f6c65@nixpkgs.nixlore.dev>
In-Reply-To: <84926@nixpkgs.nixlore.dev>
References: <84926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84926/commits/1a15216f6c65aabce970ade280da5be223b41fbb
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creates the necessary configuration file to launch cctk. The cfg file is
mostly undocumented, and while cctk appears to run fine with just
`hapi.vardatapath` set, but this is (approximately, minus nix-related
changes) what is distributed with the package.

The program never actually wrote to those paths in my testing, and
appears to operate just fine with only that one variable set, but I did
not extensively test every single option, and certainly not across every
system that is supported by the software.
---
 .../hardware/dell-command-configure.nix       | 66 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 2 files changed, 67 insertions(+)
 create mode 100644 nixos/modules/hardware/dell-command-configure.nix

diff --git a/nixos/modules/hardware/dell-command-configure.nix b/nixos/modules/hardware/dell-command-configure.nix
new file mode 100644
index 000000000000..7750e50af36f
--- /dev/null
+++ b/nixos/modules/hardware/dell-command-configure.nix
@@ -0,0 +1,66 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.hardware.dellCommandConfigure;
+
+  configFile = pkgs.writeTextFile {
+    name = "omreg.cfg";
+    text = ''
+      hapi.omilcore.version=9.3.0
+      hapi.configtool=${pkgs.dell-command-configure}/bin/dchcfg
+      hapi.installpath=${pkgs.dell-command-configure}
+      hapi.logpath=${cfg.logpath}
+      hapi.vardatapath=${cfg.vardatapath}
+
+      openmanage.openipmi.kernel.2.4.x.ver_min_major=35
+      openmanage.openipmi.kernel.2.4.x.ver_min_minor=13
+      openmanage.openipmi.kernel.2.6.x.ver_min_major=33
+      openmanage.openipmi.kernel.2.6.x.ver_min_minor=13
+      openmanage.openipmi.kernel.ver_min_major=2
+      openmanage.openipmi.kernel.ver_min_minor=6
+      openmanage.openipmi.kernel.ver_min_patch=15
+      openmanage.openipmi.rhel3.ver_min_major=35
+      openmanage.openipmi.rhel3.ver_min_minor=13
+      openmanage.openipmi.rhel4.ver_min_major=33
+      openmanage.openipmi.rhel4.ver_min_minor=13
+    '';
+  };
+in
+
+{
+  options = {
+    hardware.dellCommandConfigure = {
+      enable = mkEnableOption "Dell Command Configure";
+
+      logpath = mkOption {
+        type = types.path;
+        default = "/var/log/openmanage";
+        description = "Log path.";
+      };
+
+      vardatapath = mkOption {
+        type = types.path;
+        default = "/var/lib/openmanage";
+        description = "Data directory path.";
+      };
+    };
+  };
+
+  config = mkIf config.hardware.dellCommandConfigure.enable {
+    environment.systemPackages = [ pkgs.dell-command-configure ];
+
+    system.activationScripts.dellCommandConfigure =
+      ''
+        mkdir -p /opt/dell/srvadmin/etc
+        ln -fs ${configFile} /opt/dell/srvadmin/etc/omreg.cfg
+        mkdir -p ${cfg.logpath}
+        mkdir -p ${cfg.vardatapath}
+      '';
+  };
+
+  meta = {
+    maintainers = with maintainers; [ maxeaubrey ];
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c3d2bb85809e..66bdc7c3eb3c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -46,6 +46,7 @@
   ./hardware/cpu/amd-microcode.nix
   ./hardware/cpu/intel-microcode.nix
   ./hardware/digitalbitbox.nix
+  ./hardware/dell-command-configure.nix
   ./hardware/device-tree.nix
   ./hardware/sensor/iio.nix
   ./hardware/ksm.nix
