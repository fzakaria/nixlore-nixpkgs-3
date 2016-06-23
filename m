From: "Florian" <fmu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zstd: set meta.platforms to unix
Date: Thu, 23 Jun 2016 17:32:57 +0000
Message-ID: <16461.patch.09492d3b858b@nixpkgs.nixlore.dev>
In-Reply-To: <16461@nixpkgs.nixlore.dev>
References: <16461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16461/commits/09492d3b858b1aa32184fb113e93c4c1e5fc3ce0
X-GitHub-Login: fmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/zstd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index 04a1f2239c2d..336b332838f0 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     # The licence of the CLI programme is GPLv2+, that of the library BSD-2.
     license = with licenses; [ gpl2Plus bsd2 ];
 
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ nckx ];
   };
 }
