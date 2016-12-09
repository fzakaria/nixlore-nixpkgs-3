From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nghttp2: 1.17.0 refactor
Date: Fri, 09 Dec 2016 23:40:17 +0000
Message-ID: <21029.patch.745ea7a25d8d@nixpkgs.nixlore.dev>
In-Reply-To: <21029@nixpkgs.nixlore.dev>
References: <21029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21029/commits/745ea7a25d8dcabfb0725c0615744df8e2fa7159
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turning the dependencies unrelated to the base libnghttp2 into proper
options.
---
 .../development/libraries/nghttp2/default.nix | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
index a035cccda7f7..37deab6bc935 100644
--- a/pkgs/development/libraries/nghttp2/default.nix
+++ b/pkgs/development/libraries/nghttp2/default.nix
@@ -1,10 +1,18 @@
 { stdenv, fetchurl, pkgconfig
 
 # Optional Dependencies
-, openssl ? null, libev ? null, zlib ? null, jansson ? null, boost ? null
-, libxml2 ? null, jemalloc ? null
+, openssl ? null, libev ? null, zlib ? null
+, enableHpack ? false, jansson ? null
+, enableAsioLib ? false, boost ? null
+, enableGetAssets ? false, libxml2 ? null
+, enableJemalloc ? false, jemalloc ? null
 }:
 
+assert enableHpack -> jansson != null;
+assert enableAsioLib -> boost != null;
+assert enableGetAssets -> libxml2 != null;
+assert enableJemalloc -> jemalloc != null;
+
 stdenv.mkDerivation rec {
   name = "nghttp2-${version}";
   version = "1.17.0";
@@ -15,16 +23,14 @@ stdenv.mkDerivation rec {
     sha256 = "7685b6717d205d3a251b7dd5e73a7ca5e643bc5c01f928b82bfeed30c243f28a";
   };
 
-  # Configure script searches for a symbol which does not exist in jemalloc on Darwin
-  # Reported upstream in https://github.com/tatsuhiro-t/nghttp2/issues/233
-  postPatch = if stdenv.isDarwin && jemalloc != null then ''
-    substituteInPlace configure --replace "malloc_stats_print" "je_malloc_stats_print"
-  '' else null;
-
   outputs = [ "out" "dev" "lib" ];
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ openssl libev zlib ];
+  buildInputs = [ openssl libev zlib ]
+    ++ stdenv.lib.optional enableHpack jansson
+    ++ stdenv.lib.optional enableAsioLib boost
+    ++ stdenv.lib.optional enableGetAssets libxml2
+    ++ stdenv.lib.optional enableJemalloc jemalloc;
 
   enableParallelBuilding = true;
 
