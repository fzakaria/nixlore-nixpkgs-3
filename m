From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] kernel: enable SCHEDSTATS
Date: Wed, 13 Jul 2016 18:49:01 +0000
Message-ID: <16930.patch.d9bb159a0a2c@nixpkgs.nixlore.dev>
In-Reply-To: <16930@nixpkgs.nixlore.dev>
References: <16930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16930/commits/d9bb159a0a2c82e4289fc6c80bedefd432ac28b5
X-GitHub-Login: akavel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 624d380fe568..7080c6945feb 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -39,7 +39,7 @@ with stdenv.lib;
     DEBUG_STACKOVERFLOW n
   ''}
   RCU_TORTURE_TEST n
-  SCHEDSTATS n
+  SCHEDSTATS y
   DETECT_HUNG_TASK y
 
   # Unix domain sockets.
