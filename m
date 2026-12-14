From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] nixos/xdg: set XDG_DATA_DIRS for xdg-desktop-portal user service
Date: Mon, 14 Dec 2026 21:29:06 +0000
Message-ID: <602501.patch.8bc956d7d40e@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/8bc956d7d40e797d5b583839331645795fb4e674
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for xdg-desktop-portal-phosh, as it defaults to the
GNOME portal otherwise.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 nixos/modules/config/xdg/portal.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
index fba32aba67dd..37fcdda08b8e 100644
--- a/nixos/modules/config/xdg/portal.nix
+++ b/nixos/modules/config/xdg/portal.nix
@@ -143,7 +143,16 @@ in
       ];
 
       services.dbus.packages = packages;
-      systemd.packages = packages;
+      systemd = {
+        packages = packages;
+        user.services = {
+          xdg-desktop-portal = {
+            environment = {
+              XDG_DATA_DIRS = "${config.system.path}/share";
+            };
+          };
+        };
+      };
 
       environment = {
         systemPackages = packages ++ cfg.configPackages;
