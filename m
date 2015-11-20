From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] We want the graphical target
Date: Fri, 20 Nov 2015 11:56:31 +0000
Message-ID: <11167.patch.6175e4c3368d@nixpkgs.nixlore.dev>
In-Reply-To: <11167@nixpkgs.nixlore.dev>
References: <11167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11167/commits/6175e4c3368d0debac7c346ff4d32fbc47e6070d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/dunst.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
index 5e3c4c2eeae4..2d11b6f408b2 100644
--- a/nixos/modules/services/desktops/dunst.nix
+++ b/nixos/modules/services/desktops/dunst.nix
@@ -427,7 +427,7 @@ with lib;
 
         systemd.services.dunst = {
             description = "Dunst Daemon";
-            wantedBy    = [ "multi-user.target" ];
+            wants       = [ "graphical.target" ];
 
             serviceConfig = {
               ExecStart = "${pkgs.dunst}/bin/dunst -config ${dunstConf} ";
