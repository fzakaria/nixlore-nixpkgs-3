From: "Christine Koppelt" <cko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] change epub filename (interpreted as title & author by some epub readers)
Date: Sun, 17 Jul 2016 23:20:52 +0000
Message-ID: <17053.patch.e3293b0911e3@nixpkgs.nixlore.dev>
In-Reply-To: <17053@nixpkgs.nixlore.dev>
References: <17053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17053/commits/e3293b0911e3df042b534abefdbd0241b2adc668
X-GitHub-Login: cko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/default.nix b/doc/default.nix
index 7b192521bc26..f4f467b1f5a0 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -93,7 +93,7 @@ pkgs.stdenv.mkDerivation {
 
     cp -r $dst/images $dst/epub/OEBPS
     echo "application/epub+zip" > mimetype
-    zip -0Xq  $dst/manual.epub mimetype
-    zip -Xr9D $dst/manual.epub $dst/epub/*
+    zip -0Xq  "$dst/Nixpkgs Contributors Guide - NixOS community.epub" mimetype
+    zip -Xr9D "$dst/Nixpkgs Contributors Guide - NixOS community.epub" $dst/epub/*
   '';
 }
