From: "Drill Bear" <vklquevs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile_ncurses: Use absolute path to load libguile-ncurses
Date: Wed, 12 Oct 2016 19:54:36 +0000
Message-ID: <19494.patch.71ea89f5e17f@nixpkgs.nixlore.dev>
In-Reply-To: <19494@nixpkgs.nixlore.dev>
References: <19494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19494/commits/71ea89f5e17f9ff7203b8aad7dc6380db304ac0d
X-GitHub-Login: vklquevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/guile-modules/guile-ncurses/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/guile-modules/guile-ncurses/default.nix b/pkgs/development/guile-modules/guile-ncurses/default.nix
index a5f12e2cfe31..291b410ef93c 100644
--- a/pkgs/development/guile-modules/guile-ncurses/default.nix
+++ b/pkgs/development/guile-modules/guile-ncurses/default.nix
@@ -13,6 +13,13 @@ stdenv.mkDerivation rec {
   preConfigure =
     '' configureFlags="$configureFlags --with-guilesitedir=$out/share/guile/site" '';
 
+  postFixup =
+    '' for f in $out/share/guile/site/ncurses/**.scm; do \
+           substituteInPlace $f \
+             --replace "libguile-ncurses" "$out/lib/libguile-ncurses"; \
+       done
+    '';
+
   doCheck = false;  # XXX: 1 of 65 tests failed
 
   meta = {
