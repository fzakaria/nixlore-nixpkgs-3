From: "Colton Padden" <cmp@Coltons-MacBook-Pro.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: fix neovim on darwin - requires libmpack
Date: Mon, 13 Jun 2016 18:54:41 +0000
Message-ID: <16214.patch.e265f583952c@nixpkgs.nixlore.dev>
In-Reply-To: <16214@nixpkgs.nixlore.dev>
References: <16214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16214/commits/e265f583952c959529666cb5691d002b2b627095
X-GitHub-Login: cmpadden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmpack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libmpack/default.nix b/pkgs/development/libraries/libmpack/default.nix
index b45d5f3d2ce0..de2bb9334d5a 100644
--- a/pkgs/development/libraries/libmpack/default.nix
+++ b/pkgs/development/libraries/libmpack/default.nix
@@ -22,6 +22,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/tarruda/libmpack/";
     license = licenses.mit;
     maintainers = with maintainers; [ lovek323 garbas ];
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.darwin;
   };
 }
