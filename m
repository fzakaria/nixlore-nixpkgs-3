From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/73] feat: add cinnamon
Date: Tue, 26 Nov 2019 03:10:16 +0000
Message-ID: <74242.patch.afbbff5d61c1@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/afbbff5d61c12f445c59a977d8a8677721fade8e
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/cinnamon.nix         | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 nixos/modules/services/x11/desktop-managers/cinnamon.nix

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
new file mode 100644
index 000000000000..8f2fbc0b0e89
--- /dev/null
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -0,0 +1,39 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.xserver.desktopManager.cinnamon;
+in
+
+{
+
+  options = {
+    services.xserver.desktopManager.cinnamon = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Enable the Cinnamon desktop environment.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = with pkgs.cinnamon // pkgs; [
+
+    ]
+
+    environment.pathsToLink = [
+
+    ];
+
+    services.xserver.desktopManager.session = [{
+      name = "cinnamon";
+      bgSupport = true;
+      start = ''
+        ${pkgs.runtimeShell} # TODO &
+        waitPID=$!
+      '';
+    }];
+  };
+}
