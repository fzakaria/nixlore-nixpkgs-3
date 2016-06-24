From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mbuffer: disable darwin (its not supported)
Date: Fri, 24 Jun 2016 19:27:52 +0000
Message-ID: <16481.patch.c849871af53d@nixpkgs.nixlore.dev>
In-Reply-To: <16481@nixpkgs.nixlore.dev>
References: <16481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16481/commits/c849871af53d9d461932bbb3dde3e1bdb488a9b4
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/mbuffer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/mbuffer/default.nix b/pkgs/tools/misc/mbuffer/default.nix
index 6d09a2477122..679c372dfb73 100644
--- a/pkgs/tools/misc/mbuffer/default.nix
+++ b/pkgs/tools/misc/mbuffer/default.nix
@@ -18,6 +18,6 @@ stdenv.mkDerivation rec {
     description  = "mbuffer is a tool for buffering data streams with a large set of unique features";
     license = stdenv.lib.licenses.gpl3;
     maintainers = with stdenv.lib.maintainers; [ tokudan ];
-    platforms =  with stdenv.lib.platforms; allBut darwin;
+    platforms = with stdenv.lib.platforms; allBut darwin;
   };
 }
