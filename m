From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "vc: Broken on i686"
Date: Tue, 24 Oct 2017 21:53:33 +0000
Message-ID: <30779.patch.8b56d8e62123@nixpkgs.nixlore.dev>
In-Reply-To: <30779@nixpkgs.nixlore.dev>
References: <30779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30779/commits/8b56d8e62123f011cff90f142bdd6da24b995e8c
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not broken

This reverts commit c58c1f3b501731e3289fdae387b1c875c4e9cc8e.
---
 pkgs/development/libraries/vc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vc/default.nix b/pkgs/development/libraries/vc/default.nix
index 6a72feed73f6..1dbbcf798c9f 100644
--- a/pkgs/development/libraries/vc/default.nix
+++ b/pkgs/development/libraries/vc/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     description = "Library for multiprecision complex arithmetic with exact rounding";
     homepage = https://github.com/VcDevel/Vc;
     license = licenses.bsd3;
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = platforms.all;
     maintainers = with maintainers; [ abbradar ];
   };
 }
