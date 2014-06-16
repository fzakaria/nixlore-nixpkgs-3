From: "Mathijs Kwik" <mathijs@bluescreen303.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba really requires its daemons
Date: Mon, 16 Jun 2014 20:56:11 +0000
Message-ID: <2974.patch.464739c39166@nixpkgs.nixlore.dev>
In-Reply-To: <2974@nixpkgs.nixlore.dev>
References: <2974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2974/commits/464739c39166b81eacac459253ebcf311cf9297e
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/network-filesystems/samba.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 51a4d193d504..4218b965cd9e 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -59,7 +59,7 @@ let
   daemonService = appName: args:
     { description = "Samba Service Daemon ${appName}";
 
-      wantedBy = [ "samba.target" ];
+      requiredBy = [ "samba.target" ];
       partOf = [ "samba.target" ];
 
       environment = {
