From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] add start of mailserver role.
Date: Mon, 09 May 2016 09:37:27 +0000
Message-ID: <15317.patch.18aa6fc8940e@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/18aa6fc8940ed5266d36eeb468e3bb68ced1ced5
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/default.nix  |  1 +
 .../modules/flyingcircus/roles/mailserver.nix | 35 +++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 nixos/modules/flyingcircus/roles/mailserver.nix

diff --git a/nixos/modules/flyingcircus/roles/default.nix b/nixos/modules/flyingcircus/roles/default.nix
index 686178f51243..59ff5b5be084 100644
--- a/nixos/modules/flyingcircus/roles/default.nix
+++ b/nixos/modules/flyingcircus/roles/default.nix
@@ -19,6 +19,7 @@ in
      ./dovecot.nix
      ./generic.nix
      ./haproxy.nix
+     ./mailserver.nix
      ./mongodb.nix
      ./mysql.nix
      ./nginx.nix
diff --git a/nixos/modules/flyingcircus/roles/mailserver.nix b/nixos/modules/flyingcircus/roles/mailserver.nix
new file mode 100644
index 000000000000..e1854a87d6cc
--- /dev/null
+++ b/nixos/modules/flyingcircus/roles/mailserver.nix
@@ -0,0 +1,35 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.flyingcircus;
+  fclib = import ../lib;
+
+in
+{
+  options = {
+
+    flyingcircus.roles.mailserver = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable the Flying Circus mailserver *out* role.";
+      };
+
+    };
+  };
+
+  config = mkIf cfg.roles.mailserver.enable {
+    services.postfix.enable = true;
+
+    # Allow all networks on the SRV interface. We expect only trusted machines
+    # can reach us there (firewall).
+    services.postfix.networks =
+      if cfg.enc.parameters.interfaces ? srv
+      then builtins.attrNames cfg.enc.parameters.interfaces.srv.networks
+      else [];
+  };
+}
