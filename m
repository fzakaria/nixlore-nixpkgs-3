From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdeconnect: init module
Date: Mon, 03 Dec 2018 21:09:55 +0000
Message-ID: <51474.patch.504fb3fe5f1f@nixpkgs.nixlore.dev>
In-Reply-To: <51474@nixpkgs.nixlore.dev>
References: <51474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51474/commits/504fb3fe5f1f18ce550c1774ae18144e923f621f
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/kdeconnect.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 nixos/modules/programs/kdeconnect.nix

diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
new file mode 100644
index 000000000000..a5f45f413c32
--- /dev/null
+++ b/nixos/modules/programs/kdeconnect.nix
@@ -0,0 +1,23 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+  meta.maintainers = [ maintainers.eliasp ];
+
+  options = {
+    programs.kdeconnect = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Enable KDE Connect and configure the firewall for it.";
+      };
+    };
+  };
+
+  config = mkIf config.programs.kdeconnect.enable {
+    environment.systemPackages = [ pkgs.kdeconnect ];
+    networking.firewall.allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
+    networking.firewall.allowedUDPPortRanges = [ { from = 1714; to = 1764; } ];
+  };
+}
