From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/networkmanager: add compat alias for modem-manager.service
Date: Thu, 03 Oct 2019 14:12:27 +0000
Message-ID: <70325.patch.33b705b6b67d@nixpkgs.nixlore.dev>
In-Reply-To: <70325@nixpkgs.nixlore.dev>
References: <70325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70325/commits/33b705b6b67dc787a03ff72eab3dba26c95aec4b
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably need this as well.
---
 nixos/modules/services/networking/networkmanager.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index f880026bd0c3..eb7434c89e79 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -473,7 +473,10 @@ in {
       wantedBy = [ "network-online.target" ];
     };
 
-    systemd.services.ModemManager.aliases = [ "dbus-org.freedesktop.ModemManager1.service" ];
+    systemd.services.ModemManager.aliases = [
+      "dbus-org.freedesktop.ModemManager1.service"
+      "modem-manager.service"
+    ];
 
     systemd.services.nm-setup-hostsdirs = mkIf dynamicHostsEnabled {
       wantedBy = [ "NetworkManager.service" ];
