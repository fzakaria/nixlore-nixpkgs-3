From: "Katharina Fey" <kookie@spacekookie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mullvad: init
Date: Tue, 21 Jan 2020 18:54:58 +0000
Message-ID: <78199.patch.ce6084e7e3c8@nixpkgs.nixlore.dev>
In-Reply-To: <78199@nixpkgs.nixlore.dev>
References: <78199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78199/commits/ce6084e7e3c88c4d0b03c3f837425979f2f31461
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/networking/mullvad.nix | 34 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 nixos/modules/services/networking/mullvad.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index eadf1d2d89b3..ebea63b0a364 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -642,6 +642,7 @@
   ./services/networking/miredo.nix
   ./services/networking/mstpd.nix
   ./services/networking/mtprotoproxy.nix
+  ./services/networking/mullvad.nix
   ./services/networking/murmur.nix
   ./services/networking/mxisd.nix
   ./services/networking/namecoind.nix
diff --git a/nixos/modules/services/networking/mullvad.nix b/nixos/modules/services/networking/mullvad.nix
new file mode 100644
index 000000000000..1531025caebd
--- /dev/null
+++ b/nixos/modules/services/networking/mullvad.nix
@@ -0,0 +1,34 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.mullvad;
+in
+{
+  options.services.mullvad = {
+    enable = mkEnableOption "the Mullvad VPN daemon";
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.mullvad-vpn ];
+    
+    systemd.services."mullvad-vpn" = {
+      enable = true;
+      wantedBy = [ "multi-user.target" ];
+      path = with pkgs; [ iproute ];
+      environment = 
+        {
+          MULLVAD_SETTINGS_DIR = "/var/lib/mullvad-vpn";
+        };
+      serviceConfig = {
+        StateDirectory = "mullvad-vpn";
+        CacheDirectory = "mullvad-vpn";
+        ExecStart = ''
+          ${pkgs.mullvad-vpn}/bin/mullvad-daemon --disable-log-to-file
+        '';
+      };
+    };
+  };
+}
+ 
