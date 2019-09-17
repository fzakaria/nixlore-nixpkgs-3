From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fixup! nixos/xfce4-14: cleanup defaults slightly
Date: Tue, 17 Sep 2019 21:09:42 +0000
Message-ID: <68983.patch.0b73294d60c1@nixpkgs.nixlore.dev>
In-Reply-To: <68983@nixpkgs.nixlore.dev>
References: <68983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68983/commits/0b73294d60c14a9865bc9317acee2f14716f4d4e
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
