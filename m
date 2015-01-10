From: =?utf-8?q?Sebasti=C3=A1n_Bernardo_Galkin?= <paraseba@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] Fix networkmanager resumeCommands
Date: Sat, 10 Jan 2015 15:14:36 +0000
Message-ID: <5690.patch.a8510482d93b@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/a8510482d93b75ce8b1052c86db9bfaea663b77b
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small typo prevented the post resume script to restart network manager

(cherry picked from commit aba0d8a73d146ee79041dff3ebb4b888aaa56ad7)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 nixos/modules/services/networking/networkmanager.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 37bc1df2361b..55a93dfe64c2 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -194,7 +194,7 @@ in {
     };
 
     powerManagement.resumeCommands = ''
-      Systemctl restart network-manager
+      systemctl restart network-manager
     '';
 
     security.polkit.extraConfig = polkitConf;
