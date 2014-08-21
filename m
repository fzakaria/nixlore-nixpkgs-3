From: "Arthur Ozga" <aozgaa@umich.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fixed doc gen, unmarked broken, added x64 support
Date: Thu, 21 Aug 2014 05:58:04 +0000
Message-ID: <3705.patch.b2b968ae1c3d@nixpkgs.nixlore.dev>
In-Reply-To: <3705@nixpkgs.nixlore.dev>
References: <3705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3705/commits/b2b968ae1c3d82f9aa7d32aad53418556171cabb
X-GitHub-Login: aozgaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mit-scheme/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/mit-scheme/default.nix b/pkgs/development/compilers/mit-scheme/default.nix
index c025fc8073bb..6ec07fbdd3ef 100644
--- a/pkgs/development/compilers/mit-scheme/default.nix
+++ b/pkgs/development/compilers/mit-scheme/default.nix
@@ -29,6 +29,9 @@ stdenv.mkDerivation {
       sha256 = "0pclakzwxbqgy6wqwvs6ml62wgby8ba8xzmwzdwhx1v8wv05yw1j";
     };
 
+  # http://savannah.gnu.org/bugs/?38845
+  patches = [ ./make-doc-make.patch ];
+
   configurePhase =
     '' (cd src && ./configure)
        (cd doc && ./configure)
@@ -84,8 +87,7 @@ stdenv.mkDerivation {
 
     # Build fails on Cygwin and Darwin:
     # <http://article.gmane.org/gmane.lisp.scheme.mit-scheme.devel/489>.
-    platforms = stdenv.lib.platforms.gnu ++ stdenv.lib.platforms.freebsd;
-
-    broken = true;
+    platforms = stdenv.lib.platforms.gnu ++ stdenv.lib.platforms.freebsd
+      ++ stdenv.lib.platforms.linux;
   };
 }
