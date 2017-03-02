From: "Wei Tang" <hi@that.world>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xfce: respect pulseaudio settings in xfce4mixer
Date: Thu, 02 Mar 2017 06:28:42 +0000
Message-ID: <23382.patch.a695e460cac0@nixpkgs.nixlore.dev>
In-Reply-To: <23382@nixpkgs.nixlore.dev>
References: <23382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23382/commits/a695e460cac0cb83d9c52fec8abb1f9165b7ac67
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/xfce.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index 37523feb4140..94325e160931 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -5,6 +5,7 @@ with lib;
 let
 
   xcfg = config.services.xserver;
+  pcfg = config.hardware.pulseaudio;
   cfg = xcfg.desktopManager.xfce;
 
 in
@@ -89,7 +90,7 @@ in
         pkgs.xfce.xfce4icontheme
         pkgs.xfce.xfce4session
         pkgs.xfce.xfce4settings
-        pkgs.xfce.xfce4mixer
+       (pkgs.xfce.xfce4mixer.override { pulseaudioSupport = pcfg.enable; })
         pkgs.xfce.xfce4volumed
         pkgs.xfce.xfce4-screenshooter
         pkgs.xfce.xfconf
