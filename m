From: "Michael Gough" <innovative.engineer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] remove unpackphase
Date: Thu, 28 Jun 2018 21:19:13 +0000
Message-ID: <42745.patch.bc6ca10291dd@nixpkgs.nixlore.dev>
In-Reply-To: <42745@nixpkgs.nixlore.dev>
References: <42745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42745/commits/bc6ca10291ddcccce88fa947f56489b8a4a4bb29
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/hmetis/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/science/math/hmetis/default.nix b/pkgs/applications/science/math/hmetis/default.nix
index 94bcf1ef1441..5cab9d8aff50 100644
--- a/pkgs/applications/science/math/hmetis/default.nix
+++ b/pkgs/applications/science/math/hmetis/default.nix
@@ -12,21 +12,17 @@ stdenv.mkDerivation rec {
   };
   src = [ hmetissrc ];
 
-  unpackPhase = ''
-    tar xzvf ${hmetissrc} 
-  '';
-
   doCheck = true;
 
   installPhase = ''
     mkdir -p $out/bin
-    cp hmetis-${version}-linux/hmetis $out/bin/
+    cp hmetis $out/bin/
     patchelf --set-interpreter ${stdenv.glibc}/lib/ld-linux.so.2 $out/bin/hmetis
     patchelf --set-rpath ${stdenv.glibc}/lib $out/bin/hmetis
-    cp hmetis-${version}-linux/khmetis $out/bin/
+    cp khmetis $out/bin/
     patchelf --set-interpreter ${stdenv.glibc}/lib/ld-linux.so.2 $out/bin/khmetis
     patchelf --set-rpath ${stdenv.glibc}/lib $out/bin/khmetis
-    cp hmetis-${version}-linux/shmetis $out/bin/
+    cp shmetis $out/bin/
     patchelf --set-interpreter ${stdenv.glibc}/lib/ld-linux.so.2 $out/bin/shmetis
     patchelf --set-rpath ${stdenv.glibc}/lib $out/bin/shmetis
   '';
@@ -35,7 +31,6 @@ stdenv.mkDerivation rec {
     description = "hMETIS is a set of programs for partitioning hypergraphs";
     homepage = http://www.gnu.org/software/hello/manual/;
     license = licenses.gpl3Plus;
-    maintainers = [ maintainers.eelco ];
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
 }
