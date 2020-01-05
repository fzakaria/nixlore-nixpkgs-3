From: "Ryan Orendorff" <12442942+ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] cubical agda: function call uses lib instead of stdenv for platforms
Date: Sun, 05 Jan 2020 19:13:34 +0000
Message-ID: <76994.patch.6e68a0c22062@nixpkgs.nixlore.dev>
In-Reply-To: <76994@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994/commits/6e68a0c220621914e0bd48af4e7792bfde9460c1
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alex Rice <alexrice999@hotmail.co.uk>
---
 pkgs/development/libraries/agda/cubical/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
index 869a41b678e5..d5c9cd4693d6 100644
--- a/pkgs/development/libraries/agda/cubical/default.nix
+++ b/pkgs/development/libraries/agda/cubical/default.nix
@@ -27,7 +27,7 @@ mkDerivation rec {
     description =
       "A cubical type theory library for use with the Agda compiler";
     license = stdenv.lib.licenses.mit;
-    platforms = stdenv.lib.platforms.unix;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ ryanorendorff ];
   };
 }
