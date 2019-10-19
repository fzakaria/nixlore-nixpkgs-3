From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/gnome3: fix gnome-flashback"
Date: Sat, 19 Oct 2019 23:59:32 +0000
Message-ID: <71410.patch.42f567b30def@nixpkgs.nixlore.dev>
In-Reply-To: <71410@nixpkgs.nixlore.dev>
References: <71410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71410/commits/42f567b30def552337bf17a6d30410c16c2b47cc
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 60aedadc59030477a9340af69866c728ac05d924.

Using tests from #71212 I am now unable to reproduce there being issues
with starting the default metacity flashback session without this.
---
 nixos/modules/services/x11/desktop-managers/gnome3.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 9a402c74c052..5ad31e5b9d00 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -180,10 +180,6 @@ in
               wmCommand = "${pkgs.gnome3.metacity}/bin/metacity";
             } ++ cfg.flashback.customSessions);
 
-      systemd.packages = with pkgs.gnome3; [
-        gnome-flashback
-      ];
-
       security.pam.services.gnome-screensaver = {
         enableGnomeKeyring = true;
       };
