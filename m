From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Revert "nixos/tests/flatpak: explicitly disable gdm to fix eval"
Date: Sat, 08 Sep 2018 21:19:15 +0000
Message-ID: <46396.patch.5072f73210bb@nixpkgs.nixlore.dev>
In-Reply-To: <46396@nixpkgs.nixlore.dev>
References: <46396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46396/commits/5072f73210bb0f12ede98eed9a554f29be05740c
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7e9bd2dae1e28e8252096cc3dfdd12d353edffbd.

No longer needed after the previous commit.
---
 nixos/tests/flatpak.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/flatpak.nix b/nixos/tests/flatpak.nix
index b0c61830d05a..096b37e6e2cb 100644
--- a/nixos/tests/flatpak.nix
+++ b/nixos/tests/flatpak.nix
@@ -10,8 +10,6 @@ import ./make-test.nix ({ pkgs, ... }:
   machine = { pkgs, ... }: {
     imports = [ ./common/x11.nix ];
     services.xserver.desktopManager.gnome3.enable = true; # TODO: figure out minimal environment where the tests work
-    # common/x11.nix enables the auto display manager (lightdm)
-    services.xserver.displayManager.gdm.enable = false;
     environment.gnome3.excludePackages = pkgs.gnome3.optionalPackages;
     services.flatpak.enable = true;
     environment.systemPackages = with pkgs; [ gnupg gnome-desktop-testing ostree python2 ];
