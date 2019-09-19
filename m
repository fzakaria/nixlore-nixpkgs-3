From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! nixos/xfce4-14: cleanup defaults slightly
Date: Thu, 19 Sep 2019 17:28:15 +0000
Message-ID: <69109.patch.22f4e6e7657a@nixpkgs.nixlore.dev>
In-Reply-To: <69109@nixpkgs.nixlore.dev>
References: <69109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69109/commits/22f4e6e7657ab85d0bdfa01132f448fbdad274ca
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0b73294d60c14a9865bc9317acee2f14716f4d4e)
---
 nixos/modules/services/x11/desktop-managers/xfce4-14.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/xfce4-14.nix b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
index a521e4a8a8d0..f0f47cb70dc4 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
@@ -75,7 +75,6 @@ in
 
       mousepad
       parole
-      pavucontrol
       ristretto
       xfce4-appfinder
       xfce4-screenshooter
@@ -89,9 +88,11 @@ in
       thunar
     ] # TODO: NetworkManager doesn't belong here
       ++ optional config.networking.networkmanager.enable networkmanagerapplet
-      ++ optional config.hardware.pulseaudio.enable xfce4-pulseaudio-plugin
       ++ optional config.powerManagement.enable xfce4-power-manager
-      ++ optionals cfg.enableXfwm [
+      ++ optionals config.hardware.pulseaudio.enable [
+        pavucontrol
+        xfce4-pulseaudio-plugin
+      ] ++ optionals cfg.enableXfwm [
         xfwm4
         xfwm4-themes
       ] ++ optionals (!cfg.noDesktop) [
