From: "Ryan Orendorff" <12442942+ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] cubical agda: function call uses lib instead of stdenv for license
Date: Sun, 05 Jan 2020 19:13:35 +0000
Message-ID: <76994.patch.6c482215d0f2@nixpkgs.nixlore.dev>
In-Reply-To: <76994@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994/commits/6c482215d0f27f83824bc0d442ce93967b75d749
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alex Rice <alexrice999@hotmail.co.uk>
---
 pkgs/development/libraries/agda/cubical/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
index d5c9cd4693d6..affbf600bc89 100644
--- a/pkgs/development/libraries/agda/cubical/default.nix
+++ b/pkgs/development/libraries/agda/cubical/default.nix
@@ -26,7 +26,7 @@ mkDerivation rec {
   meta = with lib; {
     description =
       "A cubical type theory library for use with the Agda compiler";
-    license = stdenv.lib.licenses.mit;
+    license = licenses.mit;
     platforms = platforms.unix;
     maintainers = with maintainers; [ ryanorendorff ];
   };
