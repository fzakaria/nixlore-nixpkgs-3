From: "Zaoqi" <zaomir@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Fri, 02 Aug 2019 14:43:40 +0000
Message-ID: <65792.patch.612021112f69@nixpkgs.nixlore.dev>
In-Reply-To: <65792@nixpkgs.nixlore.dev>
References: <65792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65792/commits/612021112f693b876d882780cfcb936b60793290
X-GitHub-Login: zaoqi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/man-db/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
index 8d0728b7556e..ced4a156137d 100644
--- a/pkgs/tools/misc/man-db/default.nix
+++ b/pkgs/tools/misc/man-db/default.nix
@@ -63,6 +63,6 @@ stdenv.mkDerivation rec {
     homepage = http://man-db.nongnu.org;
     description = "An implementation of the standard Unix documentation system accessed using the man command";
     license = licenses.gpl2;
-    platforms = platforms.linux;
+    platforms = stdenv.lib.platforms.unix;
   };
 }
