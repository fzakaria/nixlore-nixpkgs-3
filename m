From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: add system.nixos.stateVersion alias
Date: Thu, 28 Jun 2018 23:54:45 +0000
Message-ID: <42749.patch.9119c4f95ae1@nixpkgs.nixlore.dev>
In-Reply-To: <42749@nixpkgs.nixlore.dev>
References: <42749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42749/commits/9119c4f95ae10e5016720799a3bdfec8e965d7ac
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stateVersion option has been renamed in 18.09pre, so this adds forwards
compatibility for configurations that use the new option.
---
 nixos/modules/rename.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 288634343750..a5c54cb7e5da 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -196,6 +196,7 @@ with lib;
     (mkRenamedOptionModule [ "virtualization" "growPartition" ] [ "boot" "growPartition" ])
 
     # misc/version.nix
+    (mkAliasOptionModule [ "system" "nixos" "stateVersion" ] [ "system" "stateVersion" ])
     #(mkRenamedOptionModule [ "config" "system" "nixosVersion" ] [ "config" "system" "nixos" "version" ])
     (mkRenamedOptionModule [ "config" "system" "nixosRelease" ] [ "config" "system" "nixos" "release" ])
     #(mkRenamedOptionModule [ "config" "system" "nixosVersionSuffix" ] [ "config" "system" "nixos" "versionSuffix" ])
