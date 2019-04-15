From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/deepin-turbo: init
Date: Mon, 15 Apr 2019 03:58:49 +0000
Message-ID: <59560.patch.d75fbda2929e@nixpkgs.nixlore.dev>
In-Reply-To: <59560@nixpkgs.nixlore.dev>
References: <59560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59560/commits/d75fbda2929edc1742dd829ac883669f3c07abdb
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/desktops/deepin/deepin-turbo.nix | 33 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 nixos/modules/services/desktops/deepin/deepin-turbo.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 53db0676c142..cc41124a382b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -256,6 +256,7 @@
   ./services/desktops/accountsservice.nix
   ./services/desktops/bamf.nix
   ./services/desktops/deepin/deepin-menu.nix
+  ./services/desktops/deepin/deepin-turbo.nix
   ./services/desktops/dleyna-renderer.nix
   ./services/desktops/dleyna-server.nix
   ./services/desktops/pantheon/contractor.nix
diff --git a/nixos/modules/services/desktops/deepin/deepin-turbo.nix b/nixos/modules/services/desktops/deepin/deepin-turbo.nix
new file mode 100644
index 000000000000..2f8b42de1eb8
--- /dev/null
+++ b/nixos/modules/services/desktops/deepin/deepin-turbo.nix
@@ -0,0 +1,33 @@
+# deepin-turbo
+
+{ config, pkgs, lib, ... }:
+
+{
+
+  ###### interface
+
+  options = {
+
+    services.deepin.deepin-turbo = {
+
+      enable = lib.mkEnableOption "
+        Turbo service for the Deepin Desktop Environment. It is a
+        daemon that helps to launch applications faster.
+      ";
+
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = lib.mkIf config.services.deepin.deepin-turbo.enable {
+
+    environment.systemPackages = [ pkgs.deepin.deepin-turbo ];
+
+    systemd.packages = [ pkgs.deepin.deepin-turbo ];
+
+  };
+
+}
