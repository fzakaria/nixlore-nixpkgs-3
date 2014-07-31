From: "Victor van Poppelen" <vvanpo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] plan9port: builder.sh called install script twice, meaning a redundant recompile.
Date: Thu, 31 Jul 2014 04:47:01 +0000
Message-ID: <3416.patch.f4c851f854af@nixpkgs.nixlore.dev>
In-Reply-To: <3416@nixpkgs.nixlore.dev>
References: <3416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3416/commits/f4c851f854afb819185d7319ca07b2b9785f0ede
X-GitHub-Login: vvanpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/plan9port/builder.sh | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/system/plan9port/builder.sh b/pkgs/tools/system/plan9port/builder.sh
index 2adab988c579..f97706fa7190 100644
--- a/pkgs/tools/system/plan9port/builder.sh
+++ b/pkgs/tools/system/plan9port/builder.sh
@@ -13,7 +13,6 @@ for p in $patches; do
   patch -p1 < $p
 done
 
-./INSTALL -b
 ./INSTALL -r $out/plan9
 
 export PLAN9=$out/plan9
