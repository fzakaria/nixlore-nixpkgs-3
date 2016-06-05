From: "Nick Novitski" <nicknovitski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unibilium: enable on darwin
Date: Sun, 05 Jun 2016 18:42:28 +0000
Message-ID: <16012.patch.51772231f946@nixpkgs.nixlore.dev>
In-Reply-To: <16012@nixpkgs.nixlore.dev>
References: <16012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16012/commits/51772231f9466ea6083cf523c7240321d7bd68fa
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/unibilium/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/unibilium/default.nix b/pkgs/development/libraries/unibilium/default.nix
index 63bd86ca991a..cf34c96a2fef 100644
--- a/pkgs/development/libraries/unibilium/default.nix
+++ b/pkgs/development/libraries/unibilium/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A very basic terminfo library";
     license = licenses.lgpl3Plus;
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ pSub ];
   };
 }
