From: "Maddy Guthridge" <hello@maddyguthridge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/services/desktops/gvfs: add libgphoto2 as a udev package to fix DSLR mounting
Date: Sat, 26 Dec 2026 08:06:48 +0000
Message-ID: <607550.patch.6935b27d0d39@nixpkgs.nixlore.dev>
In-Reply-To: <607550@nixpkgs.nixlore.dev>
References: <607550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607550/commits/6935b27d0d3957d09525acf6bc55c9a787730bf3
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/gvfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/gvfs.nix b/nixos/modules/services/desktops/gvfs.nix
index cebfb0820229..2a6eacfc50df 100644
--- a/nixos/modules/services/desktops/gvfs.nix
+++ b/nixos/modules/services/desktops/gvfs.nix
@@ -46,7 +46,7 @@ in
 
     systemd.packages = [ cfg.package ];
 
-    services.udev.packages = [ pkgs.libmtp.out ];
+    services.udev.packages = [ pkgs.libgphoto2 pkgs.libmtp.out ];
 
     services.udisks2.enable = true;
 
