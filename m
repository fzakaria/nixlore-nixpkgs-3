From: "Dominic Steinitz" <dominic@steinitz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Ensure blas produces pkg config files
Date: Wed, 28 Aug 2019 14:35:39 +0000
Message-ID: <67629.patch.d22bb472de2d@nixpkgs.nixlore.dev>
In-Reply-To: <67629@nixpkgs.nixlore.dev>
References: <67629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67629/commits/d22bb472de2d7e48c56db5bab440f3c39df6bb57
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/blas/default.nix         | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/science/math/blas/default.nix b/pkgs/development/libraries/science/math/blas/default.nix
index 286be260052b..5419088de20a 100644
--- a/pkgs/development/libraries/science/math/blas/default.nix
+++ b/pkgs/development/libraries/science/math/blas/default.nix
@@ -44,6 +44,19 @@ stdenv.mkDerivation rec {
     install ${dashD} -m755 libblas.so.${version} "$out/lib/libblas.so.${version}"
     ln -s libblas.so.${version} "$out/lib/libblas.so.3"
     ln -s libblas.so.${version} "$out/lib/libblas.so"
+    # Write pkgconfig aliases. Upstream report:
+    # https://github.com/xianyi/OpenBLAS/issues/1740
+    # This is a copy from openblas/default.nix
+    mkdir $out/lib/pkgconfig
+    for alias in blas cblas lapack; do
+      cat <<EOF > $out/lib/pkgconfig/$alias.pc
+Name: $alias
+Version: ${version}
+Description: $alias provided by the BLAS package.
+Cflags: -I$out/include
+Libs: -L$out/lib -lblas
+EOF
+    done
   '';
 
   preFixup = stdenv.lib.optionalString stdenv.isDarwin ''
