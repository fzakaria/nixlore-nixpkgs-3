From: "Maddy Guthridge" <hello@maddyguthridge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/services/desktops/gvfs: add libgphoto2 as a udev package to fix DSLR mounting
Date: Sat, 26 Dec 2026 08:06:48 +0000
Message-ID: <607550.patch.7cedf114e57c@nixpkgs.nixlore.dev>
In-Reply-To: <607550@nixpkgs.nixlore.dev>
References: <607550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607550/commits/7cedf114e57cb70661bfd488c39a3ac4c4f6dfb3
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/gvfs.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/gvfs.nix b/nixos/modules/services/desktops/gvfs.nix
index cebfb0820229..f221d8356462 100644
--- a/nixos/modules/services/desktops/gvfs.nix
+++ b/nixos/modules/services/desktops/gvfs.nix
@@ -46,7 +46,10 @@ in
 
     systemd.packages = [ cfg.package ];
 
-    services.udev.packages = [ pkgs.libmtp.out ];
+    services.udev.packages = [
+      pkgs.libgphoto2
+      pkgs.libmtp.out
+    ];
 
     services.udisks2.enable = true;
 
