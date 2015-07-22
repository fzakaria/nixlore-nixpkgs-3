From: "Remy Goldschmidt" <taktoa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Minor fixes to guile-gnome-platform
Date: Wed, 22 Jul 2015 18:01:53 +0000
Message-ID: <8951.patch.935567cfc5e4@nixpkgs.nixlore.dev>
In-Reply-To: <8951@nixpkgs.nixlore.dev>
References: <8951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8951/commits/935567cfc5e464bbbdb249bef4f28a5df581f2e4
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/guile-modules/guile-gnome/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/guile-modules/guile-gnome/default.nix b/pkgs/development/guile-modules/guile-gnome/default.nix
index 96fc4f016d99..421e96c72b41 100644
--- a/pkgs/development/guile-modules/guile-gnome/default.nix
+++ b/pkgs/development/guile-modules/guile-gnome/default.nix
@@ -4,13 +4,13 @@
 , pango, guileCairo, autoconf, automake, texinfo }:
 
 stdenv.mkDerivation rec {
-  name = "${pkg-name}-platform-20150123";
-  pkgName = "guile-gnome";
+  name = "guile-gnome-platform-20150123";
+  repo = "guile-gnome";
   commit = "0fcbe69797b9501b8f1283a78eb92bf43b08d080";
   savannah = "http://git.savannah.gnu.org/cgit";
   
   src = fetchurl {
-    url = "${savannah}/${pkgName}.git/snapshot/${pkgName}-${commit}.tar.gz";
+    url = "${savannah}/${repo}.git/snapshot/${repo}-${commit}.tar.gz";
     sha256 = "1jhpgi7hf7pms4hqlgi97zsxsx8q9kn488mz3hjhb56yyyivxlvp";
   };
   
