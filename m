From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] GlusterFS (server only) compiles on SmartOS
Date: Sat, 23 Nov 2013 23:29:58 +0000
Message-ID: <1270.patch.422210441ff1@nixpkgs.nixlore.dev>
In-Reply-To: <1270@nixpkgs.nixlore.dev>
References: <1270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1270/commits/422210441ff1728968719fb3c9b311d946fd34a3
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/glusterfs/default.nix | 25 ++++++++++++++++++--
 1 file changed, 23 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/glusterfs/default.nix b/pkgs/tools/filesystems/glusterfs/default.nix
index 9d4168b2d7da..1e1bd3917220 100644
--- a/pkgs/tools/filesystems/glusterfs/default.nix
+++ b/pkgs/tools/filesystems/glusterfs/default.nix
@@ -9,8 +9,8 @@ let
     url="http://download.gluster.org/pub/gluster/glusterfs/3.4/3.4.1/glusterfs-3.4.1.tar.gz";
     sha256="0fdp3bifd7n20xlmsmj374pbp11k7np71f7ibzycsvmqqviv9wdm";
   };
-  buildInputs = [
-    fuse bison flex openssl python ncurses readline
+  buildInputs = (stdenv.lib.optional (!stdenv.isSunOS) [fuse]) ++ [
+    bison flex openssl python ncurses readline
   ];
 in
 stdenv.mkDerivation
@@ -19,11 +19,32 @@ rec {
   inherit buildInputs;
   configureFlags = [
     ''--with-mountutildir="$out/sbin"''
+    (stdenv.lib.optionalString stdenv.isSunOS "--disable-fusermount")
     ];
   src = fetchurl {
     inherit (s) url sha256;
   };
 
+  patches = stdenv.lib.optional stdenv.isSunOS [./disable-non-std-dir-testing.diff];
+
+  preConfigure = stdenv.lib.optionalString stdenv.isSunOS ''
+    find . -name \*.c -or -name \*.h -exec sed -i \
+      -e 's|\su_int| uint|g'\
+      -e 's|<sys/cdefs.h>|<sys/types.h>|g' {} \;
+
+    mv ./api/src/glfs.h ./api/src/glfs.h.orig
+    cat > ./api/src/glfs.h <<-EOF
+      #ifdef        __cplusplus
+      # define __BEGIN_DECLS  extern "C" {
+      # define __END_DECLS    }
+      #else
+      # define __BEGIN_DECLS
+      # define __END_DECLS
+      #endif
+    EOF
+    cat ./api/src/glfs.h.orig >> ./api/src/glfs.h
+  '';
+
   meta = {
     inherit (s) version;
     description = "Distributed storage system";
