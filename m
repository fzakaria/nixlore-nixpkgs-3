From: "Michael Gough" <innovative.engineer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] refactor
Date: Thu, 28 Jun 2018 21:19:17 +0000
Message-ID: <42745.patch.6786094e3d4a@nixpkgs.nixlore.dev>
In-Reply-To: <42745@nixpkgs.nixlore.dev>
References: <42745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42745/commits/6786094e3d4ac7b1c011b48564092cc7c0fb8ec3
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/hmetis/default.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/science/math/hmetis/default.nix b/pkgs/applications/science/math/hmetis/default.nix
index 09bded3e577d..f6c31c8f5cfc 100644
--- a/pkgs/applications/science/math/hmetis/default.nix
+++ b/pkgs/applications/science/math/hmetis/default.nix
@@ -16,15 +16,11 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/bin
-    cp hmetis $out/bin/
-    patchelf --set-interpreter ${stdenv.glibc}/lib/ld-linux.so.2 $out/bin/hmetis
-    patchelf --set-rpath ${stdenv.glibc}/lib $out/bin/hmetis
-    cp khmetis $out/bin/
-    patchelf --set-interpreter ${stdenv.glibc}/lib/ld-linux.so.2 $out/bin/khmetis
-    patchelf --set-rpath ${stdenv.glibc}/lib $out/bin/khmetis
-    cp shmetis $out/bin/
-    patchelf --set-interpreter ${stdenv.glibc}/lib/ld-linux.so.2 $out/bin/shmetis
-    patchelf --set-rpath ${stdenv.glibc}/lib $out/bin/shmetis
+    for binaryfile in hmetis khmetis shmetis; do 
+      cp $binaryfile $out/bin
+      patchelf --set-interpreter ${stdenv.glibc}/lib/ld-linux.so.2 \
+        --set-rpath ${stdenv.glibc}/lib $out/bin/$binaryfile
+    done
   '';
 
   meta = with stdenv.lib; {
