From: "cmacrae" <calum0macrae@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] keybase service: init
Date: Mon, 08 May 2017 08:01:25 +0000
Message-ID: <25610.patch.f06b503debd4@nixpkgs.nixlore.dev>
In-Reply-To: <25610@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610/commits/f06b503debd44a486b9cc94fea8c722a3203e307
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/keybase.nix | 47 +++++++++++++++++++
 2 files changed, 48 insertions(+)
 create mode 100644 nixos/modules/services/networking/keybase.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8e300481d069..d3d84a0c1470 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -429,6 +429,7 @@
   ./services/networking/iodine.nix
   ./services/networking/ircd-hybrid/default.nix
   ./services/networking/keepalived/default.nix
+  ./services/networking/keybase.nix
   ./services/networking/kippo.nix
   ./services/networking/kresd.nix
   ./services/networking/lambdabot.nix
diff --git a/nixos/modules/services/networking/keybase.nix b/nixos/modules/services/networking/keybase.nix
new file mode 100644
index 000000000000..3e1d982ca6fb
--- /dev/null
+++ b/nixos/modules/services/networking/keybase.nix
@@ -0,0 +1,47 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.keybase;
+
+in {
+
+  ###### interface
+
+  options = {
+
+    services.keybase = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to start the Keybase service.";
+      };
+
+      package = mkOption {
+        type = types.package;
+        default = pkgs.keybase;
+        defaultText = "pkgs.keybase";
+        example = literalExample "pkgs.keybase";
+        description = "Keybase derivation to use.";
+      };
+
+    };
+  };
+
+  ###### implementation
+
+  config = mkIf cfg.enable {
+
+    systemd.user.services.keybase = {
+      description = "Keybase service";
+      serviceConfig = {
+        ExecStart = ''
+	  ${cfg.package}/bin/keybase service --auto-forked
+	'';
+        Restart = "on-failure";
+      };
+    };
+
+    environment.systemPackages = [ cfg.package ];
+  };
+}
