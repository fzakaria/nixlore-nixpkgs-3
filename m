From: "Dino A. Dai Zovi" <ddz@theta44.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Correctly set default value to empty list to match declared type.
Date: Sun, 04 Mar 2018 19:23:49 +0000
Message-ID: <36305.patch.4f0596a6921c@nixpkgs.nixlore.dev>
In-Reply-To: <36305@nixpkgs.nixlore.dev>
References: <36305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36305/commits/4f0596a6921cc0270e990c6c273f3bcccbc74d3b
X-GitHub-Login: ddz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dino A. Dai Zovi <ddz@theta44.org>
---
 nixos/modules/system/boot/initrd-network.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/initrd-network.nix b/nixos/modules/system/boot/initrd-network.nix
index 9fa686d1845d..33862b0965cc 100644
--- a/nixos/modules/system/boot/initrd-network.nix
+++ b/nixos/modules/system/boot/initrd-network.nix
@@ -50,7 +50,7 @@ in
     };
 
     boot.initrd.network.udhcpc.extraArgs = mkOption {
-      default = "";
+      default = [];
       type = types.listOf types.str;
       description = ''
         Additional command-line arguments passed verbatim to udhcpc if
