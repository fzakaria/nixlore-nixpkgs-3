From: =?utf-8?q?Micha=C5=82_Krzysztof_Feiler?= <m@mikf.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/cwm: init
Date: Sun, 29 Sep 2019 21:32:23 +0000
Message-ID: <70035.patch.d9a7c5101646@nixpkgs.nixlore.dev>
In-Reply-To: <70035@nixpkgs.nixlore.dev>
References: <70035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70035/commits/d9a7c5101646a5e33c92173adc6b1d4b76b5ded4
X-GitHub-Login: mkf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added windowManager cwm, basing on the module for dwm.
---
 .../services/x11/window-managers/cwm.nix      | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/cwm.nix

diff --git a/nixos/modules/services/x11/window-managers/cwm.nix b/nixos/modules/services/x11/window-managers/cwm.nix
new file mode 100644
index 000000000000..03375a226bb6
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/cwm.nix
@@ -0,0 +1,23 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.xserver.windowManager.cwm;
+in
+{
+  options = {
+    services.xserver.windowManager.cwm.enable = mkEnableOption "cwm";
+  };
+  config = mkIf cfg.enable {
+    services.xserver.windowManager.session = singleton
+      { name = "cwm";
+        start =
+          ''
+            cwm &
+            waitPID=$!
+          '';
+      };
+    environment.systemPackages = [ pkgs.cwm ];
+  };
+}
