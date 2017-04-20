From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] tesseract: supports darwin
Date: Thu, 20 Apr 2017 21:48:27 +0000
Message-ID: <25066.patch.f1346f58543c@nixpkgs.nixlore.dev>
In-Reply-To: <25066@nixpkgs.nixlore.dev>
References: <25066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25066/commits/f1346f58543c87d6e1fe2f0d942cd1a3552a2ac6
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/tesseract/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/tesseract/default.nix b/pkgs/applications/graphics/tesseract/default.nix
index 14335a4c2a9d..a5643da8c3a8 100644
--- a/pkgs/applications/graphics/tesseract/default.nix
+++ b/pkgs/applications/graphics/tesseract/default.nix
@@ -58,6 +58,6 @@ stdenv.mkDerivation rec {
     homepage = http://code.google.com/p/tesseract-ocr/;
     license = stdenv.lib.licenses.asl20;
     maintainers = with stdenv.lib.maintainers; [viric];
-    platforms = with stdenv.lib.platforms; linux;
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
   };
 }
