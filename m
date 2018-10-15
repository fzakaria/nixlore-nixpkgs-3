From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Merged efforts between iblech and mgttlinger
Date: Mon, 15 Oct 2018 18:49:58 +0000
Message-ID: <48479.patch.30fab95ad59f@nixpkgs.nixlore.dev>
In-Reply-To: <48479@nixpkgs.nixlore.dev>
References: <48479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48479/commits/30fab95ad59f0e14b177941f808ac834c80818ba
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tikzit/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tikzit/default.nix b/pkgs/tools/typesetting/tikzit/default.nix
index c9ee414fb198..58605205909e 100644
--- a/pkgs/tools/typesetting/tikzit/default.nix
+++ b/pkgs/tools/typesetting/tikzit/default.nix
@@ -14,15 +14,21 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ qmake qttools flex bison ];
   buildInputs = [ qtbase ];
 
+  preBuild = ''
+    sed -i '/DESTDIR/d' tikzit.pro
+    echo "DESTDIR = build" >> tikzit.pro
+    qmake
+  '';
+
   # The default installPhase tries to install under
   # /nix/store/*-qtbase-*-dev/tests/tikzit. This is not what we want.
   installPhase = ''
     mkdir -p $out/bin
-    cp tikzit $out/bin
+    cp -r $srcdir/build/source/build/* $out/bin/
   '';
 
   meta = with stdenv.lib; {
-    description = "a graphical editor for TikZ diagrams";
+    description = "A graphical tool for rapidly creating graphs and diagrams using PGF/TikZ";
     longDescription = ''
       TikZiT is a simple GUI editor for graphs and string diagrams.
       Its native file format is a subset of PGF/TikZ, which means TikZiT files
@@ -31,6 +37,6 @@ stdenv.mkDerivation rec {
     homepage = https://tikzit.github.io/;
     license = stdenv.lib.licenses.gpl3Plus;
     platforms = stdenv.lib.platforms.all;
-    maintainers = [ maintainers.iblech ];
+    maintainers = [ maintainers.iblech maintainers.mgttlinger ];
   };
 }
