From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] nixos/deepin: add dde-calendar dbus service
Date: Sun, 21 Apr 2019 00:56:55 +0000
Message-ID: <59943.patch.1294aaece603@nixpkgs.nixlore.dev>
In-Reply-To: <59943@nixpkgs.nixlore.dev>
References: <59943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59943/commits/1294aaece60303f77464ea8f2cb43d12e624e136
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/deepin/deepin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/deepin/deepin.nix b/nixos/modules/services/desktops/deepin/deepin.nix
index b76602d5ebd0..ca0bdf0fdffa 100644
--- a/nixos/modules/services/desktops/deepin/deepin.nix
+++ b/nixos/modules/services/desktops/deepin/deepin.nix
@@ -32,11 +32,13 @@
     (lib.mkIf config.services.deepin.core.enable {
       environment.systemPackages = [
         pkgs.deepin.dde-api
+        pkgs.deepin.dde-calendar
         pkgs.deepin.dde-daemon
       ];
 
       services.dbus.packages = [
         pkgs.deepin.dde-api
+        pkgs.deepin.dde-calendar
         pkgs.deepin.dde-daemon
       ];
 
