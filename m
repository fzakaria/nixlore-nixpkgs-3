From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ctodo: 1.2 -> 1.3
Date: Wed, 13 Sep 2017 16:35:31 +0000
Message-ID: <29319.patch.b31e25fccb6a@nixpkgs.nixlore.dev>
In-Reply-To: <29319@nixpkgs.nixlore.dev>
References: <29319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29319/commits/b31e25fccb6a07fc470c2fdcfe6a6eda955b603e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ctodo/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/ctodo/default.nix b/pkgs/applications/misc/ctodo/default.nix
index fefa45760d5c..0123e0c38d74 100644
--- a/pkgs/applications/misc/ctodo/default.nix
+++ b/pkgs/applications/misc/ctodo/default.nix
@@ -1,17 +1,15 @@
-{ stdenv, cmake, fetchurl, ncurses }:
+{ stdenv, cmake, fetchurl, ncurses, readline }:
 
-let
-  version = "1.2";
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   name = "ctodo-${version}";
+  version = "1.3";
 
   src = fetchurl {
     url = "https://github.com/Acolarh/ctodo/archive/v${version}.tar.gz";
-    sha256 = "0kjd84q8aw238z09yz9n1p732fh08vijaf8bk1xqlx544cgyfcjm";
+    sha256 = "1k3raigcgpwa0h8zkv5x9rycnn2iqkb9qim4q9ydqy9wbv3m32jb";
   };
 
-  buildInputs = [ stdenv cmake ncurses ];
+  buildInputs = [ stdenv cmake ncurses readline ];
 
   configurePhase = ''
     cmake -DCMAKE_INSTALL_PREFIX=$out .
