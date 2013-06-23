From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smplayer: add platform and set license to `stdenv.lib.licenses.gpl3Plus`
Date: Sun, 23 Jun 2013 09:49:43 +0000
Message-ID: <670.patch.4cad420d5c76@nixpkgs.nixlore.dev>
In-Reply-To: <670@nixpkgs.nixlore.dev>
References: <670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/670/commits/4cad420d5c7693737c39e0575ccc0e9e5ac05dc7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/smplayer/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/smplayer/default.nix b/pkgs/applications/video/smplayer/default.nix
index 21be1fdb74a6..ab48d74c00da 100644
--- a/pkgs/applications/video/smplayer/default.nix
+++ b/pkgs/applications/video/smplayer/default.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "A complete front-end for MPlayer";
     homepage = "http://smplayer.sourceforge.net/";
-    license = "GPLv3+";
+    license = stdenv.lib.licenses.gpl3Plus;
+    platforms = stdenv.lib.platforms.linux;
   };
 }
