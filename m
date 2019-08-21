From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gnome: default support for color emoji
Date: Wed, 21 Aug 2019 19:35:36 +0000
Message-ID: <67215.patch.f9ad13951265@nixpkgs.nixlore.dev>
In-Reply-To: <67215@nixpkgs.nixlore.dev>
References: <67215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67215/commits/f9ad1395126598bfe95865859e49a96872736757
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/x11/desktop-managers/gnome3.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 801e0a4d41bb..3da3fbd44797 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -170,12 +170,16 @@ in {
     # If gnome3 is installed, build vim for gtk3 too.
     nixpkgs.config.vim.gui = "gtk3";
 
-    fonts.fonts = [
-      pkgs.dejavu_fonts pkgs.cantarell-fonts
-      pkgs.source-sans-pro
-      pkgs.source-code-pro # Default monospace font in 3.32
+    fonts.fonts = with pkgs; [
+      cantarell-fonts
+      dejavu_fonts
+      noto-fonts-emoji
+      source-code-pro # Default monospace font in 3.32
+      source-sans-pro
     ];
 
+    fonts.fontconfig.penultimate.enable = false;
+
     services.xserver.displayManager.extraSessionFilePackages = [ pkgs.gnome3.gnome-session ]
       ++ map
         (wm: pkgs.gnome3.gnome-flashback.mkSessionForWm {
