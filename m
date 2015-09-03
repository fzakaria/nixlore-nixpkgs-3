From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] suitesparse: build shared library
Date: Thu, 03 Sep 2015 23:07:26 +0000
Message-ID: <9649.patch.6dd5600f2525@nixpkgs.nixlore.dev>
In-Reply-To: <9649@nixpkgs.nixlore.dev>
References: <9649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9649/commits/6dd5600f25254c9c5911ba8eb8440f098b57b7e6
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/suitesparse/default.nix      |  2 +
 .../shared_suitesparseconfig.patch            | 39 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/suitesparse/shared_suitesparseconfig.patch

diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
index f30db472b0de..eab492a8faff 100644
--- a/pkgs/development/libraries/science/math/suitesparse/default.nix
+++ b/pkgs/development/libraries/science/math/suitesparse/default.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation {
     sha256 = "1zdn1y0ij6amj7smmcslkqgbqv9yy5cwmbyzqc9v6drzdzllgbpj";
   };
 
+  patches = [ ./shared_suitesparseconfig.patch ];
+
   preConfigure = ''
     mkdir -p $out/lib
     mkdir -p $out/include
diff --git a/pkgs/development/libraries/science/math/suitesparse/shared_suitesparseconfig.patch b/pkgs/development/libraries/science/math/suitesparse/shared_suitesparseconfig.patch
new file mode 100644
index 000000000000..6dc2bda343aa
--- /dev/null
+++ b/pkgs/development/libraries/science/math/suitesparse/shared_suitesparseconfig.patch
@@ -0,0 +1,39 @@
+diff -ru3 SuiteSparse.old/SuiteSparse_config/Makefile SuiteSparse/SuiteSparse_config/Makefile
+--- SuiteSparse.old/SuiteSparse_config/Makefile	2015-08-27 23:15:02.905837087 +0300
++++ SuiteSparse/SuiteSparse_config/Makefile	2015-08-27 23:29:19.126448284 +0300
+@@ -8,17 +8,21 @@
+ 
+ include SuiteSparse_config.mk
+ 
+-ccode: libsuitesparseconfig.a
++ccode: libsuitesparseconfig.a libsuitesparseconfig.so
+ 
+-all: libsuitesparseconfig.a
++all: libsuitesparseconfig.a libsuitesparseconfig.so
+ 
+-library: libsuitesparseconfig.a
++library: libsuitesparseconfig.a libsuitesparseconfig.so
+ 
+-libsuitesparseconfig.a: SuiteSparse_config.c SuiteSparse_config.h
++SuiteSparse_config.o: SuiteSparse_config.c SuiteSparse_config.h
+ 	$(CC) $(CF) -c SuiteSparse_config.c
++
++libsuitesparseconfig.a: SuiteSparse_config.o
+ 	$(ARCHIVE) libsuitesparseconfig.a SuiteSparse_config.o
+ 	$(RANLIB) libsuitesparseconfig.a
+-	- $(RM) SuiteSparse_config.o
++
++libsuitesparseconfig.so: SuiteSparse_config.o
++	$(LD) -shared -o libsuitesparseconfig.so SuiteSparse_config.o
+ 
+ distclean: purge
+ 
+@@ -32,6 +36,8 @@
+ install:
+ 	$(CP) libsuitesparseconfig.a $(INSTALL_LIB)/libsuitesparseconfig.$(VERSION).a
+ 	( cd $(INSTALL_LIB) ; ln -sf libsuitesparseconfig.$(VERSION).a libsuitesparseconfig.a )
++	$(CP) libsuitesparseconfig.so $(INSTALL_LIB)/libsuitesparseconfig.$(VERSION).so
++	( cd $(INSTALL_LIB) ; ln -sf libsuitesparseconfig.$(VERSION).so libsuitesparseconfig.so )
+ 	$(CP) SuiteSparse_config.h $(INSTALL_INCLUDE)
+ 	chmod 644 $(INSTALL_LIB)/libsuitesparseconfig*.a
+ 	chmod 644 $(INSTALL_INCLUDE)/SuiteSparse_config.h
