From: "ndowens" <ndowens04@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modified: ../../../nixos/modules/services/scheduling/fcron.nix
Date: Fri, 03 Mar 2017 00:27:26 +0000
Message-ID: <23413.patch.dfae4fc89a04@nixpkgs.nixlore.dev>
In-Reply-To: <23413@nixpkgs.nixlore.dev>
References: <23413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23413/commits/dfae4fc89a04b50422b3add1fa3f251fc3c6ada9
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fcron-mod: changed isNormalUser to isSystemUser
---
 nixos/modules/services/scheduling/fcron.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/scheduling/fcron.nix b/nixos/modules/services/scheduling/fcron.nix
index e4ada2768715..478b182bac29 100644
--- a/nixos/modules/services/scheduling/fcron.nix
+++ b/nixos/modules/services/scheduling/fcron.nix
@@ -105,6 +105,10 @@ in
       ];
 
     environment.systemPackages = [ pkgs.fcron ];
+    users.extraUsers.fcron = {
+      isSystemUser = true;
+      description = "fcron";};
+    users.groups = { fcron = { }; };
 
     security.wrappers.fcrontab.source = "${pkgs.fcron.out}/bin/fcrontab";
     systemd.services.fcron = {
