From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] Start after the multi-user target
Date: Fri, 20 Nov 2015 11:56:32 +0000
Message-ID: <11167.patch.cb9be85ebc56@nixpkgs.nixlore.dev>
In-Reply-To: <11167@nixpkgs.nixlore.dev>
References: <11167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11167/commits/cb9be85ebc569cc79e7bbafb8adb1da7921ab3ca
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/dunst.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
index 2d11b6f408b2..dc69f041b224 100644
--- a/nixos/modules/services/desktops/dunst.nix
+++ b/nixos/modules/services/desktops/dunst.nix
@@ -427,6 +427,7 @@ with lib;
 
         systemd.services.dunst = {
             description = "Dunst Daemon";
+            after       = [ "multi-user.target" ];
             wants       = [ "graphical.target" ];
 
             serviceConfig = {
