From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rpcbind: update
Date: Wed, 18 Feb 2015 12:52:03 +0000
Message-ID: <6433.patch.aa2fd491ad84@nixpkgs.nixlore.dev>
In-Reply-To: <6433@nixpkgs.nixlore.dev>
References: <6433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6433/commits/aa2fd491ad84c4ba2137d7eaf463c76fadd95bcc
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/rpcbind/default.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/rpcbind/default.nix b/pkgs/servers/rpcbind/default.nix
index 31be5eef7c8c..854a2ab94b76 100644
--- a/pkgs/servers/rpcbind/default.nix
+++ b/pkgs/servers/rpcbind/default.nix
@@ -1,24 +1,29 @@
-{ fetchurl, stdenv, libtirpc }:
+{ fetchurl, stdenv, pkgconfig, libtirpc
+, useSystemd ? true, systemd }:
 
-stdenv.mkDerivation rec {
-  name = "rpcbind-0.2.0";
+let version = "0.2.2";
+in stdenv.mkDerivation rec {
+  name = "rpcbind-${version}";
   
   src = fetchurl {
-    url = "mirror://sourceforge/rpcbind/rpcbind-0.2.0.tar.bz2";
-    sha256 = "c92f263e0353887f16379d7708ef1fb4c7eedcf20448bc1e4838f59497a00de3";
+    url = "mirror://sourceforge/rpcbind/${version}/${name}.tar.bz2";
+    sha256 = "0acgl1c07ymnks692b90aq5ldj4h0km7n03kz26wxq6vjv3winqk";
   };
 
   patches = [ ./sunrpc.patch ];
 
-  preConfigure = ''
-    export CPPFLAGS=-I${libtirpc}/include/tirpc
-  '';
+  buildInputs = [ libtirpc ]
+             ++ stdenv.lib.optional useSystemd systemd;
 
-  buildInputs = [ libtirpc ];
+  configureFlags = stdenv.lib.optional (!useSystemd) "--with-systemdsystemunitdir=no";
 
-  meta = {
+  nativeBuildInputs = [ pkgconfig ];
+
+  meta = with stdenv.lib; {
     description = "ONC RPC portmapper";
-    license = stdenv.lib.licenses.bsd3;
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ abbradar ];
     longDescription = ''
       Universal addresses to RPC program number mapper.
     '';
