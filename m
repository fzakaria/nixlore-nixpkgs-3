From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] confd service: change default etcd port 4001 -> 2379
Date: Sat, 01 Oct 2016 22:23:30 +0000
Message-ID: <19146.patch.7d6c02d45aa4@nixpkgs.nixlore.dev>
In-Reply-To: <19146@nixpkgs.nixlore.dev>
References: <19146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19146/commits/7d6c02d45aa4320ab51342584bf27408012434fa
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New versions of etcd listen on 2379 by default.
This is also the official IANA assigned port.
---
 nixos/modules/services/misc/confd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 mode change 100644 => 100755 nixos/modules/services/misc/confd.nix

diff --git a/nixos/modules/services/misc/confd.nix b/nixos/modules/services/misc/confd.nix
old mode 100644
new mode 100755
index 72ec68dee6b3..fe13013286b8
--- a/nixos/modules/services/misc/confd.nix
+++ b/nixos/modules/services/misc/confd.nix
@@ -33,7 +33,7 @@ in {
 
     nodes = mkOption {
       description = "Confd list of nodes to connect to.";
-      default = [ "http://127.0.0.1:4001" ];
+      default = [ "http://127.0.0.1:2379" ];
       type = types.listOf types.str;
     };
 
