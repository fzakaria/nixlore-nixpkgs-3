From: "Jonas Hoersch" <coroa@online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mathematica: use stdenv.shell and extend meta information
Date: Sun, 15 Sep 2013 12:29:10 +0000
Message-ID: <968.patch.f6b07483f3cb@nixpkgs.nixlore.dev>
In-Reply-To: <968@nixpkgs.nixlore.dev>
References: <968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/968/commits/f6b07483f3cb8fe0e7901f176df2f40eef84344d
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/math/mathematica/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
index 10d646487f27..125d3cf48cee 100644
--- a/pkgs/applications/science/math/mathematica/default.nix
+++ b/pkgs/applications/science/math/mathematica/default.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
   unpackPhase = ''
     echo "=== Extracting makeself archive ==="
     # find offset from file
-    offset=$(/bin/sh -c "$(grep -axm1 -e 'offset=.*' $src); echo \$offset" $src)
+    offset=$(${stdenv.shell} -c "$(grep -axm1 -e 'offset=.*' $src); echo \$offset" $src)
     dd if="$src" ibs=$offset skip=1 | tar -xf -
     cd Unix
   '';
@@ -118,5 +118,12 @@ stdenv.mkDerivation rec {
   # we did this in prefixup already
   dontPatchELF = true;
 
-  meta.license = "unfree";
+  meta = {
+    description = "Wolfram Mathematica computational software system";
+    homepage = "http://www.wolfram.com/mathematica/";
+    license = "unfree";
+
+    platforms = stdenv.lib.platforms.unix;
+  };
+
 }
