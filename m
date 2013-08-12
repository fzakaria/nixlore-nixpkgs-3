From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flpsed: fixed license; added homepage; added platform; removed stdenv from buildInputs
Date: Mon, 12 Aug 2013 12:19:03 +0000
Message-ID: <825.patch.750a7881d428@nixpkgs.nixlore.dev>
In-Reply-To: <825@nixpkgs.nixlore.dev>
References: <825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/825/commits/750a7881d428d8a2230c96b226be33c972fec60d
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/flpsed/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/flpsed/default.nix b/pkgs/applications/editors/flpsed/default.nix
index 7c68e897f3d3..ca481f1081d3 100644
--- a/pkgs/applications/editors/flpsed/default.nix
+++ b/pkgs/applications/editors/flpsed/default.nix
@@ -8,11 +8,13 @@ stdenv.mkDerivation {
     sha1 = "7966fd3b6fb3aa2a376386533ed4421ebb66ad62";
   };
 
-  buildInputs = [ stdenv fltk13 ghostscript ];
+  buildInputs = [ fltk13 ghostscript ];
 
   meta = {
     description = "A WYSIWYG PostScript annotator.";
-    license = "GPL";
+    homepage = "http://http://flpsed.org/flpsed.html";
+    license = "GPLv3";
+    platforms = stdenv.lib.platforms.all;
   };
 
 }
