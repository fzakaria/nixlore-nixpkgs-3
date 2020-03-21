From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/filesender: init
Date: Sat, 21 Mar 2020 13:19:50 +0000
Message-ID: <83077.patch.a454a5b503ed@nixpkgs.nixlore.dev>
In-Reply-To: <83077@nixpkgs.nixlore.dev>
References: <83077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83077/commits/a454a5b503eddc8841f575b1623794784b1d807f
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                  |  1 +
 nixos/modules/services/web-apps/filesender.nix | 14 ++++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/filesender.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index dba2593bbef5..7f91dabb69be 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -818,6 +818,7 @@
   ./services/web-apps/cryptpad.nix
   ./services/web-apps/documize.nix
   ./services/web-apps/dokuwiki.nix
+  ./services/web-apps/filesender.nix
   ./services/web-apps/frab.nix
   ./services/web-apps/gotify-server.nix
   ./services/web-apps/grocy.nix
diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
new file mode 100644
index 000000000000..05975864036d
--- /dev/null
+++ b/nixos/modules/services/web-apps/filesender.nix
@@ -0,0 +1,14 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.filesender;
+in {
+  options.services.filesender = {
+    enable = mkEnableOption "filesender";
+  };
+
+  config = mkIf cfg.enable {
+  };
+}
