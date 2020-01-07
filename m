From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plan9port:
Date: Tue, 07 Jan 2020 13:20:02 +0000
Message-ID: <77228.patch.2a43b27906db@nixpkgs.nixlore.dev>
In-Reply-To: <77228@nixpkgs.nixlore.dev>
References: <77228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77228/commits/2a43b27906dbb5b2307dc66dce2d4f34bc6cd76a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add NixOS option to make Plan 9 from User Space globally available via the
PLAN9 environmental variable.
---
 nixos/modules/module-list.nix        |  1 +
 nixos/modules/programs/plan9port.nix | 23 +++++++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 nixos/modules/programs/plan9port.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1abf87dfcc63..e23ffa086d4d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -135,6 +135,7 @@
   ./programs/nm-applet.nix
   ./programs/npm.nix
   ./programs/oblogout.nix
+  ./programs/plan9port.nix
   ./programs/plotinus.nix
   ./programs/qt5ct.nix
   ./programs/screen.nix
diff --git a/nixos/modules/programs/plan9port.nix b/nixos/modules/programs/plan9port.nix
new file mode 100644
index 000000000000..b647f0413b73
--- /dev/null
+++ b/nixos/modules/programs/plan9port.nix
@@ -0,0 +1,23 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+{
+  options.programs.plan9port = {
+    enable = mkOption {
+      description = ''
+        Whether to make Plan 9 from User Space available from the $PLAN9
+        environmental variable. The Plan 9 programs can be then be added to a
+        shell environment via the <command>export PATH=$PATH:$PLAN9/bin</command>
+        command. Be advised that Plan9port comes with many programs having the
+        same name and function as UNIX utilities but incompatible option flags,
+        so the order in which the PATH variable is structured is important!
+      '';
+      default = false;
+      type = types.bool;
+    };
+  };
+
+  config = mkIf config.programs.plan9port.enable {
+    environment.sessionVariables.PLAN9 = "${pkgs.plan9port}/plan9";
+  };
+}
