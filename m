From: "Alexey Lebedeff" <alebedev@mirantis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i2pd module: fix typo
Date: Fri, 30 Dec 2016 13:35:35 +0000
Message-ID: <21525.patch.9021bc5f2917@nixpkgs.nixlore.dev>
In-Reply-To: <21525@nixpkgs.nixlore.dev>
References: <21525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21525/commits/9021bc5f2917a463cab5f78039a12589a19eeb7f
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/i2pd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/i2pd.nix b/nixos/modules/services/networking/i2pd.nix
index 578376764eba..abb7a4e9137c 100644
--- a/nixos/modules/services/networking/i2pd.nix
+++ b/nixos/modules/services/networking/i2pd.nix
@@ -147,7 +147,7 @@ let
   host = ${tun.address}
   port = ${tun.port}
   inport = ${tun.inPort}
-  accesslist = ${concatStringSep "," tun.accessList}
+  accesslist = ${builtins.concatStringsSep "," tun.accessList}
   '')
   }
   '';
