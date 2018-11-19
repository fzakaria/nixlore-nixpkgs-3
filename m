From: "Francesco Zanini" <francesco@zanini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Use distfiles
Date: Mon, 19 Nov 2018 18:51:55 +0000
Message-ID: <50771.patch.5efb4643e2ea@nixpkgs.nixlore.dev>
In-Reply-To: <50771@nixpkgs.nixlore.dev>
References: <50771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50771/commits/5efb4643e2ea36bf9b49a1848a436428cd568dc2
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/pkgconf/default.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/misc/pkgconf/default.nix b/pkgs/development/tools/misc/pkgconf/default.nix
index 34e08ba9ebed..120b824a773f 100644
--- a/pkgs/development/tools/misc/pkgconf/default.nix
+++ b/pkgs/development/tools/misc/pkgconf/default.nix
@@ -1,22 +1,13 @@
-{ stdenv, fetchgit, automake, autoconf, libtool }:
+{ stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
   name = "pkgconf-1.5.4";
 
-  src = fetchgit {
-    url = "https://git.dereferenced.org/pkgconf/pkgconf.git";
-    rev = "74133eda31bc1ed5947b4a3a854001e320b6c1fe";
-    sha256 = "159fxbwm5shz8p95jp28wrjvinlhmp42dy60pqg34psjn41wq1q4";
+  src = fetchurl {
+    url = "https://distfiles.dereferenced.org/pkgconf/${name}.tar.xz";
+    sha256 = "0r26qmij9lxpz183na3dxj6lamcma94cjhasy19fya44w2j68n4w";
   };
 
-  buildInputs = [ automake autoconf libtool ];
-
-  preConfigurePhases = ["autogenPhase"];
-
-  autogenPhase = ''
-    ./autogen.sh
-  '';
-
   meta = with stdenv.lib; {
     description = "Package compiler and linker metadata toolkit";
     homepage = https://git.dereferenced.org/pkgconf/pkgconf;
