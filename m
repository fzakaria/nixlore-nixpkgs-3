From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] dunst service: use default.target again
Date: Mon, 03 Oct 2016 04:10:37 +0000
Message-ID: <19183.patch.4ec2309bc762@nixpkgs.nixlore.dev>
In-Reply-To: <19183@nixpkgs.nixlore.dev>
References: <19183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19183/commits/4ec2309bc762d80228663ca8a8647d576bd0bd79
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/dunst.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktops/dunst.nix b/nixos/modules/services/desktops/dunst.nix
index e093043c040b..7ae95b6c4e53 100644
--- a/nixos/modules/services/desktops/dunst.nix
+++ b/nixos/modules/services/desktops/dunst.nix
@@ -440,7 +440,7 @@ with lib;
     environment.systemPackages = [ pkgs.dunst ];
     systemd.user.services.dunst = {
       description = "Dunst: lightweight and customizable notification daemon";
-      wantedBy = [ "graphical.target" ];
+      wantedBy = [ "default.target" ];
       serviceConfig = {
         Type = "dbus";
         BusName = "org.freedesktop.Notifications";
