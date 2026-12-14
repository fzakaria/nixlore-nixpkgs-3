From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_xdg: fix manpage directory and build on aarch64
Date: Mon, 14 Dec 2026 23:17:26 +0000
Message-ID: <602553.patch.0b3fbc4c15e0@nixpkgs.nixlore.dev>
In-Reply-To: <602553@nixpkgs.nixlore.dev>
References: <602553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602553/commits/0b3fbc4c15e0713cf01bed76a88ae3dbdb5cff9d
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam_xdg/fix-aarch64.patch      | 18 ++++++++++++++++++
 .../by-name/pa/pam_xdg/fix-man-directory.patch | 13 +++++++++++++
 pkgs/by-name/pa/pam_xdg/package.nix            | 11 ++++++++---
 3 files changed, 39 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/pa/pam_xdg/fix-aarch64.patch
 create mode 100644 pkgs/by-name/pa/pam_xdg/fix-man-directory.patch

diff --git a/pkgs/by-name/pa/pam_xdg/fix-aarch64.patch b/pkgs/by-name/pa/pam_xdg/fix-aarch64.patch
new file mode 100644
index 000000000000..31d04ed53bfb
--- /dev/null
+++ b/pkgs/by-name/pa/pam_xdg/fix-aarch64.patch
@@ -0,0 +1,18 @@
+diff --git a/makefile b/makefile2
+index f103f4f..d81634a 100644
+--- a/makefile
++++ b/makefile2
+@@ -31,8 +31,12 @@ CFLAGS = -DNDEBUG \
+ 	-fstrict-aliasing -fstrict-overflow \
+ 	-fstack-protector-strong \
+ 	-D_FORTIFY_SOURCE=3 \
+-	-fcf-protection=full \
+ 	-fPIE -fPIC
++
++ifneq ($(shell arch),aarch64)
++CFLAGS += -fcf-protection=full
++endif
++
+ LDF_SUN=
+ LDF_X=-Wl,-z,relro -Wl,-z,now -Wl,-z,noexecstack -Wl,--as-needed -Wl,--enable-new-dtags -fPIE -pie
+ LDFLAGS=$$(x=$$(uname); [ "$${x}" = "$${x\#Sun*}" ] && echo "$(SULDF_X)" || echo "$(SULDF_SUN)") -shared
diff --git a/pkgs/by-name/pa/pam_xdg/fix-man-directory.patch b/pkgs/by-name/pa/pam_xdg/fix-man-directory.patch
new file mode 100644
index 000000000000..5e95340a6913
--- /dev/null
+++ b/pkgs/by-name/pa/pam_xdg/fix-man-directory.patch
@@ -0,0 +1,13 @@
+diff --git a/makefile b/makefile2
+index f103f4f..f554364 100644
+--- a/makefile
++++ b/makefile2
+@@ -2,7 +2,7 @@
+ #@ For example "$ make -f pam_xdg.makefile DESTDIR=.x CC=clang".
+ 
+ PREFIX =
+-MANPREFIX = $(PREFIX)/usr
++MANPREFIX = $(PREFIX)
+ DESTDIR =
+ LIBDIR = $(DESTDIR)$(PREFIX)/lib/security
+ MANDIR = $(DESTDIR)$(MANPREFIX)/share/man/man8
diff --git a/pkgs/by-name/pa/pam_xdg/package.nix b/pkgs/by-name/pa/pam_xdg/package.nix
index f701edfc67d7..6410cca4c623 100644
--- a/pkgs/by-name/pa/pam_xdg/package.nix
+++ b/pkgs/by-name/pa/pam_xdg/package.nix
@@ -5,12 +5,12 @@
   pam,
   coreutils,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pam_xdg";
   version = "0.8.5";
 
   src = fetchurl {
-    url = "https://ftp.sdaoden.eu/pam_xdg-${version}.tar.gz";
+    url = "https://ftp.sdaoden.eu/pam_xdg-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-o4Fol6LouBQVLiGMAszEB+zBkBj8C1xMp057AvH3nl4=";
   };
 
@@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
     pam
   ];
 
+  patches = [
+    ./fix-aarch64.patch
+    ./fix-man-directory.patch
+  ];
+
   postPatch = ''
     substituteInPlace pam_xdg.c \
       --replace-fail '"/usr/bin/rm"' '"${coreutils}/bin/rm"'
@@ -34,4 +39,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix;
     maintainers = with lib; [ maintainers.aanderse ];
   };
-}
+})
