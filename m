From: "Jakob Gillich" <jakob@gillich.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome3: removed duplicate line
Date: Wed, 23 Dec 2015 00:30:28 +0000
Message-ID: <11891.patch.2ce8c140fcd4@nixpkgs.nixlore.dev>
In-Reply-To: <11891@nixpkgs.nixlore.dev>
References: <11891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11891/commits/2ce8c140fcd4756f302fdf8d26537715357e2a8a
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/gnome3.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 886a6c884013..c1e14e45d759 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -140,9 +140,6 @@ in {
           # Update user dirs as described in http://freedesktop.org/wiki/Software/xdg-user-dirs/
           ${pkgs.xdg-user-dirs}/bin/xdg-user-dirs-update
 
-          # Find the mouse
-          export XCURSOR_PATH=~/.icons:${config.system.path}/share/icons
-
           ${gnome3.gnome_session}/bin/gnome-session&
           waitPID=$!
         '';
