From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] znc: new service module
Date: Wed, 30 Apr 2014 12:52:33 +0000
Message-ID: <2451.patch.75c3d24eab83@nixpkgs.nixlore.dev>
In-Reply-To: <2451@nixpkgs.nixlore.dev>
References: <2451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2451/commits/75c3d24eab83b469bb39f3ada70604b29141b2fe
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                |  2 +
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/services/networking/znc.nix | 60 +++++++++++++++++++++++
 3 files changed, 63 insertions(+)
 create mode 100644 nixos/modules/services/networking/znc.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 3f6aaa15bb4f..605b3092949d 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -131,6 +131,7 @@
       starbound = 120;
       hydra = 122;
       spiped = 123;
+      znc = 124;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -236,6 +237,7 @@
       grsecurity = 121;
       hydra = 122;
       spiped = 123;
+      znc = 124;
 
       # When adding a gid, make sure it doesn't match an existing uid. And don't use gids above 399!
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f98b621111fd..1fa4acab4a92 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -229,6 +229,7 @@
   ./services/networking/wicd.nix
   ./services/networking/wpa_supplicant.nix
   ./services/networking/xinetd.nix
+  ./services/networking/znc.nix
   ./services/printing/cupsd.nix
   ./services/scheduling/atd.nix
   ./services/scheduling/cron.nix
diff --git a/nixos/modules/services/networking/znc.nix b/nixos/modules/services/networking/znc.nix
new file mode 100644
index 000000000000..7078b5bbbbb1
--- /dev/null
+++ b/nixos/modules/services/networking/znc.nix
@@ -0,0 +1,60 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.znc;
+
+in
+
+{
+  ###### interface
+  options = {
+    services.znc.enable = mkOption {
+      default = false;
+      description = ''
+        Whether to enable the ZNC IRC bouncer. ZNC edits its configuration
+        at runtime so the inital configuration must be generated manually.
+         Use <literal>znc --datadir /var/lib/znc/ --makeconf</literal> to
+	create a configuration at <literal>/var/lib/znc/configs/znc.conf</literal>.
+      '';
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf config.services.znc.enable {
+
+    users.extraUsers = singleton
+      { name = "znc";
+        uid = config.ids.uids.znc;
+        home = "/var/lib/znc";
+        createHome = true;
+      };
+
+    users.extraGroups = singleton
+      { name = "znc";
+        gid = config.ids.gids.znc;
+      };
+
+    systemd.services.znc = {
+      description = "IRC bouncer";
+      after    = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart  = "${pkgs.znc}/bin/znc -f -d /var/lib/znc";
+	ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+	ExecStop   = "${pkgs.coreutils}/bin/kill -INT $MAINPID";
+        User  = config.ids.uids.znc;
+	Group = config.ids.gids.znc;
+      };
+    };
+
+    system.activationScripts.znc = ''
+      ${pkgs.coreutils}/bin/chown -R znc:znc /var/lib/znc
+    '';
+
+  };
+
+}
\ No newline at end of file
