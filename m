From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nixos/deepin: add deepin-turbo systemd service
Date: Sun, 21 Apr 2019 00:56:54 +0000
Message-ID: <59943.patch.788b45fa13db@nixpkgs.nixlore.dev>
In-Reply-To: <59943@nixpkgs.nixlore.dev>
References: <59943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59943/commits/788b45fa13db03ba1b314c79475a908eb3cd72a2
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/deepin/deepin.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
index eff9c05fdce3..b76602d5ebd0 100644
--- a/nixos/modules/services/desktops/deepin/deepin.nix
+++ b/nixos/modules/services/desktops/deepin/deepin.nix
@@ -17,6 +17,11 @@
       DBus service for unified menus in Deepin Desktop Environment.
     ";
 
+    services.deepin.deepin-turbo.enable = lib.mkEnableOption "
+      Turbo service for the Deepin Desktop Environment. It is a daemon
+      that helps to launch applications faster.
+    ";
+
   };
 
 
@@ -57,12 +62,18 @@
       };
 
       services.deepin.deepin-menu.enable = true;
+      services.deepin.deepin-turbo.enable = true;
     })
 
     (lib.mkIf config.services.deepin.deepin-menu.enable {
       services.dbus.packages = [ pkgs.deepin.deepin-menu ];
     })
 
+    (lib.mkIf config.services.deepin.deepin-turbo.enable {
+      environment.systemPackages = [ pkgs.deepin.deepin-turbo ];
+      systemd.packages = [ pkgs.deepin.deepin-turbo ];
+    })
+
   ];
 
 }
