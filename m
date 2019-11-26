From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/73] fix: cinnamon fonts
Date: Tue, 26 Nov 2019 03:11:27 +0000
Message-ID: <74242.patch.94d8de5fa96a@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/94d8de5fa96aceb55d6edc9022eb8dc2edcefab4
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/x11/desktop-managers/cinnamon.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index f6d6fe2ff534..27173ffb52d9 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -37,14 +37,22 @@ in
       # packages
       nemo
 
-      # theme (TODO: .theme option)
+      # theme
       pkgs.gnome3.adwaita-icon-theme
+      pkgs.gnome3.gnome-themes-extra
     ];
 
     environment.pathsToLink = [
       "/share" # TODO: https://github.com/NixOS/nixpkgs/issues/47173
     ];
 
+    fonts.fonts = with pkgs; [
+      cantarell-fonts
+      dejavu_fonts
+      source-code-pro # Default monospace font in 3.32
+      source-sans-pro
+    ];
+
     services.xserver.desktopManager.session = [
       {
         name = "cinnamon";
