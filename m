From: "Aneesh Agrawal" <aneeshusa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/salt-minion: Make system packages available
Date: Thu, 14 Jun 2018 06:47:31 +0000
Message-ID: <41977.patch.07b6b0091a8b@nixpkgs.nixlore.dev>
In-Reply-To: <41977@nixpkgs.nixlore.dev>
References: <41977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41977/commits/07b6b0091a8b890b5e7251c80a60fefbed653b16
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes system-wide packages available to the minion,
which makes remote execution through Salt much more ergonomic.
---
 nixos/modules/services/admin/salt/minion.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/admin/salt/minion.nix b/nixos/modules/services/admin/salt/minion.nix
index be2c5e2f83d5..f28eb5c77642 100644
--- a/nixos/modules/services/admin/salt/minion.nix
+++ b/nixos/modules/services/admin/salt/minion.nix
@@ -41,9 +41,9 @@ in
       description = "Salt Minion";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-      path = with pkgs; [
-        utillinux
-      ];
+      path = [
+        (builtins.dirOf config.security.wrapperDir)
+      ] ++ config.environment.profiles;
       serviceConfig = {
         ExecStart = "${pkgs.salt}/bin/salt-minion --config-dir=${configDir}";
         LimitNOFILE = 8192;
