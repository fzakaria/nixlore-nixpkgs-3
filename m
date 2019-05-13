From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] MIN Reduce patching by using substituteInPlace
Date: Mon, 13 May 2019 05:52:25 +0000
Message-ID: <61430.patch.2c58877f74a9@nixpkgs.nixlore.dev>
In-Reply-To: <61430@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430/commits/2c58877f74a9d6c99ad32769fbdfcc04b136be8e
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/blast/default.nix   |  3 ++-
 .../science/biology/blast/no_slash_bin.patch          | 11 -----------
 2 files changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/science/biology/blast/default.nix b/pkgs/applications/science/biology/blast/default.nix
index 06b57792d84e..b7eb887aa360 100644
--- a/pkgs/applications/science/biology/blast/default.nix
+++ b/pkgs/applications/science/biology/blast/default.nix
@@ -46,7 +46,8 @@ stdenv.mkDerivation rec {
             --replace /bin/echo ${coreutils}/bin/echo
     done
     for mk in src/build-system/Makefile.meta_p \
-        src/build-system/Makefile.rules_with_autodep.in; do
+        src/build-system/Makefile.rules_with_autodep.in \
+        src/build-system/Makefile.protobuf.in ; do
 
         substituteInPlace $mk \
             --replace /bin/mv ${coreutils}/bin/mv
diff --git a/pkgs/applications/science/biology/blast/no_slash_bin.patch b/pkgs/applications/science/biology/blast/no_slash_bin.patch
index 3fbcf85927bd..9b78ac579264 100644
--- a/pkgs/applications/science/biology/blast/no_slash_bin.patch
+++ b/pkgs/applications/science/biology/blast/no_slash_bin.patch
@@ -169,17 +169,6 @@ diff -u --recursive ncbi-blast-2.9.0+-src/scripts/common/impl/strip_for_install.
  BINTOUCH = $(TOUCH)
  LN_S     = @LN_S@
  GREP     = @GREP@
---- ncbi-blast-2.9.0+-src/src/build-system/Makefile.protobuf.in	2018-08-10 02:31:01.000000000 +0800
-+++ ncbi-blast-2.9.0+-src.patched/src/build-system/Makefile.protobuf.in	2019-05-15 15:22:53.159858809 +0800
-@@ -63,7 +63,7 @@
- 
- $(INCLUDEDIR)/%.pb.h: %.pb.cc # not .h, to avoid duplicate protoc runs
- 	$(MKDIR) -p $(INCLUDEDIR)
--	/bin/mv -f $*.pb.h $@
-+	mv -f $*.pb.h $@
- 
- $(INCLUDEDIR)/%.pb.hpp: $(INCLUDEDIR)/%.pb.h
- 	@echo '#warning "*.pb.hpp headers are deprecated,"' > $@.tmp
 --- ncbi-blast-2.9.0+-src/src/build-system/configure	2019-03-05 00:49:08.000000000 +0800
 +++ ncbi-blast-2.9.0+-src.patched/src/build-system/configure	2019-05-15 16:55:40.711795042 +0800
 @@ -10417,10 +10417,6 @@
