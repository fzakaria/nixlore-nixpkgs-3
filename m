From: "Andreas Wiese" <aw-devel@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/evilwm: allow enabling evilwm through services.xserver.windowManager.evilwm.*
Date: Mon, 20 Nov 2017 06:52:23 +0000
Message-ID: <31850.patch.f5f601a7f2f9@nixpkgs.nixlore.dev>
In-Reply-To: <31850@nixpkgs.nixlore.dev>
References: <31850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31850/commits/f5f601a7f2f9e841ae424ccdeea831fade5eda0b
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/window-managers/evilwm.nix   | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 nixos/modules/services/x11/window-managers/evilwm.nix

diff --git a/nixos/modules/services/x11/window-managers/evilwm.nix b/nixos/modules/services/x11/window-managers/evilwm.nix
new file mode 100644
index 000000000000..6e19e3572c79
--- /dev/null
+++ b/nixos/modules/services/x11/window-managers/evilwm.nix
@@ -0,0 +1,25 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.xserver.windowManager.evilwm;
+in
+{
+  ###### interface
+  options = {
+    services.xserver.windowManager.evilwm.enable = mkEnableOption "evilwm";
+  };
+
+  ###### implementation
+  config = mkIf cfg.enable {
+    services.xserver.windowManager.session = singleton {
+      name = "evilwm";
+      start = ''
+	${pkgs.evilwm}/bin/evilwm &
+	waitPID=$!
+      '';
+    };
+    environment.systemPackages = [ pkgs.evilwm ];
+  };
+}
