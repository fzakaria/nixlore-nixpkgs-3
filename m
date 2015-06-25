From: "James Baird" <james@pancake-labs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] Patch grafana 2
Date: Thu, 25 Jun 2015 03:50:56 +0000
Message-ID: <8495.patch.e8b12bfb8930@nixpkgs.nixlore.dev>
In-Reply-To: <8495@nixpkgs.nixlore.dev>
References: <8495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8495/commits/e8b12bfb89300a4fa0c2fbd8140dfa4d611552d0
X-GitHub-Login: severian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/grafana/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/grafana/default.nix b/pkgs/development/tools/misc/grafana/default.nix
index 244e81196362..a65f0fe9564b 100644
--- a/pkgs/development/tools/misc/grafana/default.nix
+++ b/pkgs/development/tools/misc/grafana/default.nix
@@ -1,4 +1,8 @@
-{ stdenv, fetchurl }:
+{ stdenv, fetchurl, glibc, patchelf }:
+
+let
+  loaderAmd64 = "${glibc}/lib/ld-linux-x86-64.so.2";
+in
 
 with stdenv.lib;
 
@@ -11,7 +15,13 @@ stdenv.mkDerivation rec {
     sha1 = "4291aada705bb69e32bd9467fbd6d0d0789e2c59";
   };
 
-  phases = ["unpackPhase" "installPhase"];
+
+  phases = ["unpackPhase" "patchPhase" "installPhase"];
+
+  patchPhase = ''
+    $patchelf --set-interpreter ${loaderAmd64} bin/grafana-server
+  '';
+
   installPhase = ''
     mkdir -p $out && cp -R * $out
   '';
