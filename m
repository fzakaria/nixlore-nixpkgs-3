From: "Jonas Schwabe" <jonas@jnugh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdm: fix restart of display-manager after nixos-rebuild - fix restart of display-manager due to a conflict with getty@tty1 - fixes #21439
Date: Sat, 28 Oct 2017 13:54:30 +0000
Message-ID: <30893.patch.4a180dac60e0@nixpkgs.nixlore.dev>
In-Reply-To: <30893@nixpkgs.nixlore.dev>
References: <30893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30893/commits/4a180dac60e066f52268b69820bafa89dc4ba0d3
X-GitHub-Login: jnugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/gdm.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 83c5c95dae7e..45a67ac040b8 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -125,7 +125,6 @@ in
       "getty@tty1.service"
     ];
 
-    systemd.services.display-manager.conflicts = [ "getty@tty1.service" ];
     systemd.services.display-manager.serviceConfig = {
       # Restart = "always"; - already defined in xserver.nix
       KillMode = "mixed";
