From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <vcunat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] glu: fix the pkg-config file (fixes #14260)
Date: Sun, 10 Apr 2016 18:45:57 +0000
Message-ID: <14575.patch.04e2196d8276@nixpkgs.nixlore.dev>
In-Reply-To: <14575@nixpkgs.nixlore.dev>
References: <14575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14575/commits/04e2196d82769cae2d4e4c30468d3155fae6cad5
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a7d34e0c1368de8ffb1f026722d6f1774bff73a5)
---
 pkgs/development/libraries/mesa-glu/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/mesa-glu/default.nix b/pkgs/development/libraries/mesa-glu/default.nix
index 0ea73a3a57f0..8d433461d0c5 100644
--- a/pkgs/development/libraries/mesa-glu/default.nix
+++ b/pkgs/development/libraries/mesa-glu/default.nix
@@ -7,6 +7,9 @@ stdenv.mkDerivation rec {
     url = "ftp://ftp.freedesktop.org/pub/mesa/glu/${name}.tar.bz2";
     sha256 = "04nzlil3a6fifcmb95iix3yl8mbxdl66b99s62yzq8m7g79x0yhz";
   };
+  postPatch = ''
+    echo 'Cflags: -I''${includedir}' >> glu.pc.in
+  '';
 
   buildInputs = [ pkgconfig ];
   propagatedBuildInputs = [ mesa_noglu ];
