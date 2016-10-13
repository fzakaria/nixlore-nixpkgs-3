From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] keystone: typo
Date: Thu, 13 Oct 2016 20:29:47 +0000
Message-ID: <19529.patch.f0a8ece74024@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/f0a8ece74024036d82818a7fc5b5413f12057396
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/keystone.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
index 91b73b9ea895..89bf08e7653c 100644
--- a/nixos/modules/virtualisation/keystone.nix
+++ b/nixos/modules/virtualisation/keystone.nix
@@ -167,7 +167,7 @@ in {
                 keystone user-role-add --tenant ${cfg.keystoneAdminTenant} --user ${cfg.keystoneAdminUsername} --role admin
                 keystone service-create --type identity --name keystone
                 ID=$(keystone service-get keystone | awk '/ id / { print $4 }')
-                keystone endpoint-create --region RegionOne --service $ID --publicurl http://{cfg.endpointPublic}:5000/v2.0 --adminurl http://localhost:35357/v2.0 --internalurl http://localhost:5000/v2.0
+                keystone endpoint-create --region RegionOne --service $ID --publicurl http://${cfg.endpointPublic}:5000/v2.0 --adminurl http://localhost:35357/v2.0 --internalurl http://localhost:5000/v2.0
             fi
 	'';
         serviceConfig = {
