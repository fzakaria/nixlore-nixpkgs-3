From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libqb: 0.17.2 -> 1.0.3
Date: Mon, 04 Mar 2019 04:30:09 +0000
Message-ID: <56804.patch.2c8c1f7f37f2@nixpkgs.nixlore.dev>
In-Reply-To: <56804@nixpkgs.nixlore.dev>
References: <56804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56804/commits/2c8c1f7f37f2f64bded51070820e73aadd45c88a
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* build docs
* multiple outputs
* upstream patch for build fix
* triton preFixup
---
 pkgs/development/libraries/libqb/default.nix | 26 ++++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/libqb/default.nix b/pkgs/development/libraries/libqb/default.nix
index 25b088f99ec8..4efda5c67abb 100644
--- a/pkgs/development/libraries/libqb/default.nix
+++ b/pkgs/development/libraries/libqb/default.nix
@@ -1,14 +1,30 @@
-{ stdenv, fetchurl, pkgconfig }:
+{ stdenv, fetchurl, fetchpatch, pkgconfig, autoreconfHook, doxygen }:
 
 stdenv.mkDerivation rec{
-  name = "libqb-0.17.2";
+  pname = "libqb";
+  version = "1.0.3";
 
   src = fetchurl {
-    url = "https://fedorahosted.org/releases/q/u/quarterback/${name}.tar.xz";
-    sha256 = "1zpl45p3n6dn1jgbsrrmccrmv2mvp8aqmnl0qxfjf7ymkrj9qhcs";
+    url = "https://github.com/ClusterLabs/libqb/releases/download/v${version}/${pname}-${version}.tar.xz";
+    sha256 = "1xzlx9agx7fir151ni3lwsjp6aicjpqd80xw1fhykgx49dbahax0";
   };
 
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ autoreconfHook pkgconfig doxygen ];
+
+  outputs = [ "out" "dev" "doc" "man" ];
+
+  patches = [
+    (fetchurl {
+      url = "https://github.com/ClusterLabs/libqb/commit/6d62b64752c2a94acc3974be4b2528f4d05363cf.patch";
+      sha256 = "178ygfq6v4qla1b39i5q44083d6jbiihcr6b29dir78kysv426bz";
+    })
+  ];
+
+  # Purity fix
+  preFixup = ''
+    grep -q "$TMPDIR" "$out"/lib/libqb.la
+    sed -i "s,\(inherited_linker_flags='\).*,\1'," "$out"/lib/libqb.la
+  '';
 
   meta = with stdenv.lib; {
     homepage = https://github.com/clusterlabs/libqb;
