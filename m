From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] dunst service: graphical.target > default.target
Date: Mon, 03 Oct 2016 04:10:35 +0000
Message-ID: <19183.patch.083a20705938@nixpkgs.nixlore.dev>
In-Reply-To: <19183@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183/commits/083a20705938bb2692bf2890d1609547fd827751
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/dunst.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
index b20e4a2929cf..d2552f72ae7a 100644
--- a/nixos/modules/services/desktops/dunst.nix
+++ b/nixos/modules/services/desktops/dunst.nix
@@ -446,7 +446,7 @@ with lib;
     environment.systemPackages = [ pkgs.dunst ];
     systemd.user.services.dunst = {
       description = "Dunst: lightweight and customizable notification daemon";
-      wantedBy = [ "default.target" ];
+      wantedBy = [ "graphical.target" ];
       serviceConfig = {
         Type = "dbus";
         BusName = "org.freedesktop.Notifications";
