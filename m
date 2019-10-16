From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/gnome3: add comment about failing gdm in x11
Date: Wed, 16 Oct 2019 00:20:34 +0000
Message-ID: <71212.patch.f7fed7d2c95b@nixpkgs.nixlore.dev>
In-Reply-To: <71212@nixpkgs.nixlore.dev>
References: <71212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71212/commits/f7fed7d2c95b86f6b66695c8711c4e75af5c2756
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gnome3/flashback.nix | 1 +
 nixos/tests/gnome3/xorg.nix      | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/tests/gnome3/flashback.nix b/nixos/tests/gnome3/flashback.nix
index 4694dde96ebb..94977c4adb83 100644
--- a/nixos/tests/gnome3/flashback.nix
+++ b/nixos/tests/gnome3/flashback.nix
@@ -15,6 +15,7 @@ let
 
     services.xserver.enable = true;
 
+    # See: https://github.com/NixOS/nixpkgs/issues/66443
     services.xserver.displayManager.gdm.enable = false;
     services.xserver.displayManager.lightdm.enable = true;
     services.xserver.displayManager.lightdm.autoLogin.enable = true;
diff --git a/nixos/tests/gnome3/xorg.nix b/nixos/tests/gnome3/xorg.nix
index e3736144cd4b..c6ca892e3ce9 100644
--- a/nixos/tests/gnome3/xorg.nix
+++ b/nixos/tests/gnome3/xorg.nix
@@ -11,6 +11,7 @@ import ../make-test.nix ({ pkgs, ...} : {
 
       services.xserver.enable = true;
 
+      # See: https://github.com/NixOS/nixpkgs/issues/66443
       services.xserver.displayManager.gdm.enable = false;
       services.xserver.displayManager.lightdm.enable = true;
       services.xserver.displayManager.lightdm.autoLogin.enable = true;
