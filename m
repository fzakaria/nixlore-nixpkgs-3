From: =?utf-8?q?Merlin_G=C3=B6ttlinger?= <megoettlinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] tikzit: Parallel building and qualification
Date: Mon, 15 Oct 2018 18:50:05 +0000
Message-ID: <48479.patch.b6fe3e9988ce@nixpkgs.nixlore.dev>
In-Reply-To: <48479@nixpkgs.nixlore.dev>
References: <48479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48479/commits/b6fe3e9988ce22eaf27c42b9ff5e0337c5881502
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tikzit/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/typesetting/tikzit/default.nix b/pkgs/tools/typesetting/tikzit/default.nix
index 426f9dc886cf..23d8093606be 100644
--- a/pkgs/tools/typesetting/tikzit/default.nix
+++ b/pkgs/tools/typesetting/tikzit/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ qmake qttools flex bison ];
   buildInputs = [ qtbase ];
 
+  enableParallelBuilding = true;
+
   meta = with stdenv.lib; {
     description = "A graphical tool for rapidly creating graphs and diagrams using PGF/TikZ";
     longDescription = ''
@@ -22,8 +24,8 @@ stdenv.mkDerivation rec {
       can be included directly in papers typeset using LaTeX.
     '';
     homepage = https://tikzit.github.io/;
-    license = stdenv.lib.licenses.gpl3Plus;
-    platforms = stdenv.lib.platforms.all;
+    license = licenses.gpl3Plus;
+    platforms = platforms.all;
     maintainers = [ maintainers.iblech maintainers.mgttlinger ];
   };
 }
