From: "Alex Branham" <alex.branham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.git2r: Use system libgit2
Date: Fri, 14 Jun 2019 15:08:46 +0000
Message-ID: <63129.patch.00b202e34a28@nixpkgs.nixlore.dev>
In-Reply-To: <63129@nixpkgs.nixlore.dev>
References: <63129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63129/commits/00b202e34a28a8fbcfda80ffa2d01740fae0c460
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise git2r builds a bundled libgit2
---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e571c72232c7..3ecd81d39f99 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -258,7 +258,7 @@ let
     Formula = [ pkgs.gmp ];
     geoCount = [ pkgs.gsl_1 ];
     gdtools = [ pkgs.cairo.dev pkgs.fontconfig.lib pkgs.freetype.dev ];
-    git2r = [ pkgs.zlib.dev pkgs.openssl.dev pkgs.libssh2.dev ];
+    git2r = [ pkgs.zlib.dev pkgs.openssl.dev pkgs.libssh2.dev pkgs.libgit2 pkgs.pkgconfig ];
     GLAD = [ pkgs.gsl_1 ];
     glpkAPI = [ pkgs.gmp pkgs.glpk ];
     gmp = [ pkgs.gmp.dev ];
