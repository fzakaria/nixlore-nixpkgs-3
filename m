From: "montag451" <montag451@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] librdmacm: add pkg-config support
Date: Mon, 05 Dec 2016 10:50:40 +0000
Message-ID: <20916.patch.e797cfaeb642@nixpkgs.nixlore.dev>
In-Reply-To: <20916@nixpkgs.nixlore.dev>
References: <20916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20916/commits/e797cfaeb642633ecabeed5366e7fb3b743c2d75
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/librdmacm/default.nix           | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/librdmacm/default.nix b/pkgs/development/libraries/librdmacm/default.nix
index 2b8720357a13..791e59cbc906 100644
--- a/pkgs/development/libraries/librdmacm/default.nix
+++ b/pkgs/development/libraries/librdmacm/default.nix
@@ -1,7 +1,8 @@
 { stdenv, fetchurl, libibverbs }:
 
 stdenv.mkDerivation rec {
-  name = "librdmacm-1.0.21";
+  name = "librdmacm-${version}";
+  version = "1.0.21";
 
   src = fetchurl {
     url = "https://www.openfabrics.org/downloads/rdmacm/${name}.tar.gz";
@@ -10,6 +11,22 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libibverbs ];
 
+  postInstall = ''
+    mkdir -p $out/lib/pkgconfig
+    cat >$out/lib/pkgconfig/rdmacm.pc <<EOF
+    prefix=$out
+    exec_prefix=\''${prefix}
+    libdir=\''${exec_prefix}/lib
+    includedir=\''${prefix}/include
+
+    Name: RDMA library
+    Version: ${version}
+    Description: Library for managing RDMA connections
+    Libs: -L\''${libdir} -lrdmacm
+    Cflags: -I\''${includedir}
+    EOF
+  '';
+
   meta = with stdenv.lib; {
     homepage = https://www.openfabrics.org/;
     platforms = with platforms; linux ++ freebsd;
