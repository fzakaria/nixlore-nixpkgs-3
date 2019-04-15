From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dde-api: init
Date: Mon, 15 Apr 2019 01:23:58 +0000
Message-ID: <59544.patch.a57ac992c030@nixpkgs.nixlore.dev>
In-Reply-To: <59544@nixpkgs.nixlore.dev>
References: <59544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59544/commits/a57ac992c030fdc9bde2718fac3cb9d9bcae449b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/desktops/deepin/dde-api.nix      | 41 +++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 nixos/modules/services/desktops/deepin/dde-api.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 53db0676c142..838455c718e5 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -255,6 +255,7 @@
   ./services/databases/virtuoso.nix
   ./services/desktops/accountsservice.nix
   ./services/desktops/bamf.nix
+  ./services/desktops/deepin/dde-api.nix
   ./services/desktops/deepin/deepin-menu.nix
   ./services/desktops/dleyna-renderer.nix
   ./services/desktops/dleyna-server.nix
diff --git a/nixos/modules/services/desktops/deepin/dde-api.nix b/nixos/modules/services/desktops/deepin/dde-api.nix
new file mode 100644
index 000000000000..a8af844fa7bf
--- /dev/null
+++ b/nixos/modules/services/desktops/deepin/dde-api.nix
@@ -0,0 +1,41 @@
+# dde-api
+
+{ config, pkgs, lib, ... }:
+
+{
+
+  ###### interface
+
+  options = {
+
+    services.deepin.dde-api = {
+
+      enable = lib.mkEnableOption
+        "Services provided by the Deepin Desktop Environment API";
+
+    };
+
+  };
+
+
+  ###### implementation
+
+  config = lib.mkIf config.services.deepin.dde-api.enable {
+
+    environment.systemPackages = [ pkgs.deepin.dde-api ];
+
+    services.dbus.packages = [ pkgs.deepin.dde-api ];
+
+    systemd.packages = [ pkgs.deepin.dde-api ];
+
+    users.groups.deepin-sound-player = { };
+
+    users.users.deepin-sound-player = {
+      description = "Deepin sound player";
+      group = "deepin-sound-player";
+      isSystemUser = true;
+    };
+
+  };
+
+}
