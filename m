From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] nixos/deepin: add dde-api services and user/group
Date: Sun, 21 Apr 2019 00:56:51 +0000
Message-ID: <59943.patch.7c60ac71cf07@nixpkgs.nixlore.dev>
In-Reply-To: <59943@nixpkgs.nixlore.dev>
References: <59943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59943/commits/7c60ac71cf0712b45ecd322acad9db11e4d56f3c
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/deepin/deepin.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
index 14d2124476a1..f3dfd78d0ff5 100644
--- a/nixos/modules/services/desktops/deepin/deepin.nix
+++ b/nixos/modules/services/desktops/deepin/deepin.nix
@@ -22,17 +22,28 @@
 
     (lib.mkIf config.services.deepin.core.enable {
       environment.systemPackages = [
+        pkgs.deepin.dde-api
         pkgs.deepin.dde-daemon
       ];
 
       services.dbus.packages = [
+        pkgs.deepin.dde-api
         pkgs.deepin.dde-daemon
       ];
 
       systemd.packages = [
+        pkgs.deepin.dde-api
         pkgs.deepin.dde-daemon
       ];
 
+      users.groups.deepin-sound-player = { };
+
+      users.users.deepin-sound-player = {
+        description = "Deepin sound player";
+        group = "deepin-sound-player";
+        isSystemUser = true;
+      };
+
       users.groups.dde-daemon = { };
 
       users.users.dde-daemon = {
