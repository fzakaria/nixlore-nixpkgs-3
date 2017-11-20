From: =?utf-8?q?Katona_L=C3=A1szl=C3=B3?= <muoniurn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] avogadro: 1.1.1 -> 1.2.0
Date: Mon, 20 Nov 2017 22:34:10 +0000
Message-ID: <31876.patch.8b07f746a422@nixpkgs.nixlore.dev>
In-Reply-To: <31876@nixpkgs.nixlore.dev>
References: <31876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31876/commits/8b07f746a4225777ec9037671aa2a9d0846101d7
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/avogadro/default.nix           | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/chemistry/avogadro/default.nix b/pkgs/applications/science/chemistry/avogadro/default.nix
index 878dfde8f4e2..231b897f2f27 100644
--- a/pkgs/applications/science/chemistry/avogadro/default.nix
+++ b/pkgs/applications/science/chemistry/avogadro/default.nix
@@ -1,11 +1,13 @@
-{ stdenv, fetchurl, cmake, qt4, zlib, eigen, openbabel, pkgconfig, mesa, libX11, doxygen }:
+{ stdenv, fetchFromGitHub, cmake, qt4, zlib, eigen, openbabel, pkgconfig, mesa, libX11, doxygen }:
 
 stdenv.mkDerivation rec {
-  name = "avogadro-1.1.1";
+  name = "avogadro-1.2";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/avogadro/${name}.tar.bz2";
-    sha256 = "050ag9p4vg7jg8hj1wqfv7lsm6ar2isxjw2vw85s49vsl7g7nvzy";
+  src = fetchFromGitHub {
+    owner = "cryos";
+    repo = "avogadro";
+    rev = "8ac8408ac6113d375cdcaf233f89854a23fa280c";
+    sha256 = "00mvkjdgsw6g8d2jwgfsin2r1my1pgh78p8p9ywvsvl4syc476fv";
   };
 
   buildInputs = [ qt4 eigen zlib openbabel mesa libX11 ];
