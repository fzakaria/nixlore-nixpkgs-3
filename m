From: "Dominic Steinitz" <dominic@steinitz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Resolve comments
Date: Wed, 28 Aug 2019 14:35:40 +0000
Message-ID: <67629.patch.220e6caad534@nixpkgs.nixlore.dev>
In-Reply-To: <67629@nixpkgs.nixlore.dev>
References: <67629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67629/commits/220e6caad53479062aadc938f04721143faa9738
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/blas/default.nix         | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/science/math/blas/default.nix b/pkgs/development/libraries/science/math/blas/default.nix
index 5419088de20a..ff9bbf87ed00 100644
--- a/pkgs/development/libraries/science/math/blas/default.nix
+++ b/pkgs/development/libraries/science/math/blas/default.nix
@@ -44,19 +44,16 @@ stdenv.mkDerivation rec {
     install ${dashD} -m755 libblas.so.${version} "$out/lib/libblas.so.${version}"
     ln -s libblas.so.${version} "$out/lib/libblas.so.3"
     ln -s libblas.so.${version} "$out/lib/libblas.so"
-    # Write pkgconfig aliases. Upstream report:
-    # https://github.com/xianyi/OpenBLAS/issues/1740
-    # This is a copy from openblas/default.nix
+    # Write pkgconfig alias.
+    # See also openblas/default.nix
     mkdir $out/lib/pkgconfig
-    for alias in blas cblas lapack; do
-      cat <<EOF > $out/lib/pkgconfig/$alias.pc
-Name: $alias
+    cat <<EOF > $out/lib/pkgconfig/blas.pc
+Name: blas
 Version: ${version}
-Description: $alias provided by the BLAS package.
+Description: blas provided by the BLAS package.
 Cflags: -I$out/include
 Libs: -L$out/lib -lblas
 EOF
-    done
   '';
 
   preFixup = stdenv.lib.optionalString stdenv.isDarwin ''
