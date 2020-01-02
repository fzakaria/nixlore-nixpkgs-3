From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/apropos: init
Date: Thu, 02 Jan 2020 20:56:28 +0000
Message-ID: <76841.patch.a0d28eca7a20@nixpkgs.nixlore.dev>
In-Reply-To: <76841@nixpkgs.nixlore.dev>
References: <76841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76841/commits/a0d28eca7a2021d383ccff1d902d2c97211537af
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #14472
---
 nixos/modules/misc/apropos.nix | 33 +++++++++++++++++++++++++++++++++
 nixos/modules/module-list.nix  |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 nixos/modules/misc/apropos.nix

diff --git a/nixos/modules/misc/apropos.nix b/nixos/modules/misc/apropos.nix
new file mode 100644
index 000000000000..6e662cdfdae5
--- /dev/null
+++ b/nixos/modules/misc/apropos.nix
@@ -0,0 +1,33 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.documentation.apropos;
+
+in
+
+{
+
+  options.documentation.apropos = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to crete an apropos cache for the generated system path.
+        '';
+      };
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.tmpfiles.rules = [ "d /var/cache/man 0755 root root -" ];
+
+    system.activationScripts.apropos = ''
+      ${pkgs.mandb}/bin/mandb
+    '';
+
+  };
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 914f9a878b0c..68ddc10d8fea 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -79,6 +79,7 @@
   ./i18n/input-method/nabi.nix
   ./i18n/input-method/uim.nix
   ./installer/tools/tools.nix
+  ./misc/apropos.nix
   ./misc/assertions.nix
   ./misc/crashdump.nix
   ./misc/documentation.nix
