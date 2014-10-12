From: "Alastair Pharo" <asppsa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Minor improvements to pure-gsl package
Date: Sun, 12 Oct 2014 12:20:53 +0000
Message-ID: <4494.patch.8fabf87fe132@nixpkgs.nixlore.dev>
In-Reply-To: <4494@nixpkgs.nixlore.dev>
References: <4494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4494/commits/8fabf87fe132a4b93b71a858495ac8f21b481462
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/pure-modules/pure-gsl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/pure-modules/pure-gsl/default.nix b/pkgs/development/pure-modules/pure-gsl/default.nix
index d92219e30aca..0b0d3aae4280 100644
--- a/pkgs/development/pure-modules/pure-gsl/default.nix
+++ b/pkgs/development/pure-modules/pure-gsl/default.nix
@@ -1,10 +1,10 @@
-{ stdenv, fetchurl, pure, pkgconfig, gmp, gsl, mpfr }:
+{ stdenv, fetchurl, pure, pkgconfig, gsl }:
 
 stdenv.mkDerivation {
   name = "pure-gsl-0.12";
   src = fetchurl {
     url = https://bitbucket.org/purelang/pure-lang/downloads/pure-gsl-0.12.tar.gz;
-    md5 = "8e90a851ff4abd9cf4bf61a0acf5ddae";
+    sha256 = "06bdd873d5417d90ca35093056a060b77365123ed24c3ac583cd3922d4c78a75";
   };
 
   buildInputs = [ pkgconfig ];
