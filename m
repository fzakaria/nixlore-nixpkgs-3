From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cdrtools: 3.02a06 -> 3.02a09
Date: Sat, 19 Oct 2019 21:32:49 +0000
Message-ID: <71405.patch.382ca30e76e9@nixpkgs.nixlore.dev>
In-Reply-To: <71405@nixpkgs.nixlore.dev>
References: <71405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71405/commits/382ca30e76e960672fb15edf1192192361de3b42
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cdrtools/default.nix   | 37 -------------------
 .../misc/cdrtools/fix-paths.patch             | 32 ----------------
 pkgs/tools/cd-dvd/cdrtools/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++--
 4 files changed, 41 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/misc/cdrtools/default.nix
 delete mode 100644 pkgs/applications/misc/cdrtools/fix-paths.patch
 create mode 100644 pkgs/tools/cd-dvd/cdrtools/default.nix

diff --git a/pkgs/applications/misc/cdrtools/default.nix b/pkgs/applications/misc/cdrtools/default.nix
deleted file mode 100644
index 20bfe727f6d3..000000000000
--- a/pkgs/applications/misc/cdrtools/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ stdenv, fetchurl, acl, libcap, Carbon, IOKit }:
-
-stdenv.mkDerivation rec {
-  pname = "cdrtools";
-  version = "3.02a06";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/cdrtools/${pname}-${version}.tar.bz2";
-    sha256 = "1cayhfbhj5g2vgmkmq5scr23k0ka5fsn0dhn0n9yllj386csnygd";
-  };
-
-  patches = [ ./fix-paths.patch ];
-
-  buildInputs = if stdenv.isDarwin then [ Carbon IOKit ] else [ acl libcap ];
-
-  postPatch = ''
-    sed "/\.mk3/d" -i libschily/Targets.man
-    substituteInPlace man/Makefile --replace "man4" ""
-  '';
-
-  dontConfigure = true;
-
-  GMAKE_NOWARN = true;
-
-  makeFlags = [ "INS_BASE=/" "INS_RBASE=/" "DESTDIR=$(out)" ];
-
-  meta = with stdenv.lib; {
-    homepage = https://sourceforge.net/projects/cdrtools/;
-    description = "Highly portable CD/DVD/BluRay command line recording software";
-    license = with licenses; [ gpl2 lgpl2 cddl ];
-    platforms = with platforms; linux ++ darwin;
-    # Licensing issues: This package contains code licensed under CDDL, GPL2
-    # and LGPL2. There is a debate regarding the legality of distributing this
-    # package in binary form.
-    hydraPlatforms = [];
-  };
-}
diff --git a/pkgs/applications/misc/cdrtools/fix-paths.patch b/pkgs/applications/misc/cdrtools/fix-paths.patch
deleted file mode 100644
index f4a541210880..000000000000
--- a/pkgs/applications/misc/cdrtools/fix-paths.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff -ru3 cdrtools-3.01-old/DEFAULTS/Defaults.linux cdrtools-3.01/DEFAULTS/Defaults.linux
---- cdrtools-3.01-old/DEFAULTS/Defaults.linux	2015-12-11 17:37:21.505848835 +0300
-+++ cdrtools-3.01/DEFAULTS/Defaults.linux	2015-12-11 17:37:32.155828925 +0300
-@@ -57,7 +57,8 @@
- # Installation config stuff
- #
- ###########################################################################
--INS_BASE=	/opt/schily
-+#INS_BASE=	/opt/schily
-+INS_BASE=	$(out)
- INS_KBASE=	/
- INS_RBASE=	/
- #
-Only in cdrtools-3.01/DEFAULTS: Defaults.linux.orig
-diff -ru3 cdrtools-3.01-old/RULES/rules.prg cdrtools-3.01/RULES/rules.prg
---- cdrtools-3.01-old/RULES/rules.prg	2015-12-11 17:37:21.500848844 +0300
-+++ cdrtools-3.01/RULES/rules.prg	2015-12-11 17:38:29.890720987 +0300
-@@ -43,10 +43,10 @@
- #
- #SHELL=		/bin/sh
- 
--LN=		/bin/ln
--SYMLINK=	/bin/ln -s
--RM=		/bin/rm
--MV=		/bin/mv
-+LN=		ln
-+SYMLINK=	ln -s
-+RM=		rm
-+MV=		mv
- LORDER=		lorder
- TSORT=		tsort
- CTAGS=		vctags
diff --git a/pkgs/tools/cd-dvd/cdrtools/default.nix b/pkgs/tools/cd-dvd/cdrtools/default.nix
new file mode 100644
index 000000000000..f4f07143a207
--- /dev/null
+++ b/pkgs/tools/cd-dvd/cdrtools/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchurl, m4, acl, libcap, Carbon, IOKit }:
+
+stdenv.mkDerivation rec {
+  pname = "cdrtools";
+  version = "3.02a09";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/cdrtools/${pname}-${version}.tar.bz2";
+    sha256 = "10ayj48jax2pvsv6j5gybwfsx7b74zdjj84znwag7wwf8n7l6a5a";
+  };
+
+  nativeBuildInputs = [ m4 ];
+  buildInputs = if stdenv.isDarwin then [ Carbon IOKit ] else [ acl libcap ];
+
+  postPatch = ''
+    sed "/\.mk3/d" -i libschily/Targets.man
+    substituteInPlace man/Makefile --replace "man4" ""
+    substituteInPlace RULES/rules.prg --replace "/bin/" ""
+  '';
+
+  dontConfigure = true;
+
+  makeFlags = [ "GMAKE_NOWARN=true" "INS_BASE=/" "INS_RBASE=/" "DESTDIR=${placeholder "out"}" ];
+
+  enableParallelBuilding = false; # parallel building fails on some linux machines
+
+  meta = with stdenv.lib; {
+    homepage = "http://cdrtools.sourceforge.net/private/cdrecord.html";
+    description = "Highly portable CD/DVD/BluRay command line recording software";
+    license = with licenses; [ cddl gpl2 lgpl21 ];
+    platforms = with platforms; linux ++ darwin;
+    # Licensing issues: This package contains code licensed under CDDL, GPL2
+    # and LGPL2. There is a debate regarding the legality of distributing this
+    # package in binary form.
+    hydraPlatforms = [];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6f68f87f917..6d2abd198aab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2201,6 +2201,10 @@ in
 
   cdrkit = callPackage ../tools/cd-dvd/cdrkit { };
 
+  cdrtools = callPackage ../tools/cd-dvd/cdrtools {
+    inherit (darwin.apple_sdk.frameworks) Carbon IOKit;
+  };
+
   mdf2iso = callPackage ../tools/cd-dvd/mdf2iso { };
 
   nrg2iso = callPackage ../tools/cd-dvd/nrg2iso { };
@@ -17820,10 +17824,6 @@ in
     inherit (darwin.apple_sdk.frameworks) Carbon;
   };
 
-  cdrtools = callPackage ../applications/misc/cdrtools {
-    inherit (darwin.apple_sdk.frameworks) Carbon IOKit;
-  };
-
   centerim = callPackage ../applications/networking/instant-messengers/centerim { };
 
   cgit = callPackage ../applications/version-management/git-and-tools/cgit {
