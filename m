From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iputils: 20180629 -> 20190324
Date: Sun, 24 Mar 2019 21:48:18 +0000
Message-ID: <58224.patch.4ef5c12cf250@nixpkgs.nixlore.dev>
In-Reply-To: <58224@nixpkgs.nixlore.dev>
References: <58224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58224/commits/4ef5c12cf25066ac95899d8fd5773de103cb287a
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* move to meson for build (required)
* opt-in for traceroute6, rarpd
* pg3/ipg was dropped by upstream
* build manpages, required kludging xmlns:db -> xmlns (?!)
  in order to have reasonable results.
  Feedback on this requested, it may be wrong way to fix this
  and if it's right with more confidence than I have about it
  the issue/change should be sent upstream.
---
 pkgs/os-specific/linux/iputils/default.nix    | 77 ++++++-------------
 pkgs/os-specific/linux/iputils/timespec.patch | 32 ++++++++
 2 files changed, 55 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/os-specific/linux/iputils/timespec.patch

diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
index 2248f0329c60..5503230c8f80 100644
--- a/pkgs/os-specific/linux/iputils/default.nix
+++ b/pkgs/os-specific/linux/iputils/default.nix
@@ -1,15 +1,13 @@
 { stdenv, fetchFromGitHub, fetchpatch
-, libxslt, docbook_xsl, docbook_xml_dtd_44
-, libcap, nettle, libidn2, openssl
+, libxslt, docbook5, docbook5_xsl
+, libcap, nettle, libidn2, openssl, libgcrypt
+, meson, ninja, pkgconfig, gettext
 }:
 
 with stdenv.lib;
 
 let
-  time = "20180629";
-  # ninfod probably could build on cross, but the Makefile doesn't pass --host
-  # etc to the sub configure...
-  withNinfod = stdenv.hostPlatform == stdenv.buildPlatform;
+  time = "20190324";
   sunAsIsLicense = {
     fullName = "AS-IS, SUN MICROSYSTEMS license";
     url = "https://github.com/iputils/iputils/blob/s${time}/rdisc.c";
@@ -21,62 +19,33 @@ in stdenv.mkDerivation {
     owner = "iputils";
     repo = "iputils";
     rev = "s${time}";
-    sha256 = "19rpl48pjgmyqlm4h7sml5gy7yg4cxciadxcs24q1zj40c05jls0";
+    sha256 = "0b755gv3370c0rrphx14mrsqjb396zqnsm9lsws842a4k4zrqmvi";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "dont-hardcode-the-location-of-xsltproc.patch";
-      url = "https://github.com/iputils/iputils/commit/d0ff83e87ea9064d9215a18e93076b85f0f9e828.patch";
-      sha256 = "05wrwf0bfmax69bsgzh3b40n7rvyzw097j8z5ix0xsg0kciygjvx";
-    })
-    (fetchpatch {
-      name = "add-missing-idn-declarations.patch";
-      url = "https://github.com/iputils/iputils/commit/5007d7067918fb3d950d34c01d059e5222db679a.patch";
-      sha256 = "0dhgxdhjcbb2q6snm3mjp38l066knykmrx4k8rn167cizn7akpdx";
-    })
-    (fetchpatch {
-      name = "fix-ping-idn.patch";
-      url = "https://github.com/iputils/iputils/commit/25899e849aa3abc1ad29ebf0b830262a859eaed5.patch";
-      sha256 = "1bqjcdjjnc2j6indcli7s7gbbhkcaligvh94asixfrmjzkbn533n";
-    })
+  mesonFlags = [
+    "-DBUILD_TRACEROUTE6=true"
+    "-DBUILD_RARPD=true"
   ];
 
+  patches = [ ./timespec.patch ];
   prePatch = ''
-    substituteInPlace doc/custom-man.xsl \
-      --replace "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
-    for xmlFile in doc/*.xml; do
-      substituteInPlace $xmlFile \
-        --replace "http://www.oasis-open.org/docbook/xml/4.4/docbookx.dtd" "${docbook_xml_dtd_44}/xml/dtd/docbook/docbookx.dtd"
+    for f in doc/{custom-man.xsl,meson.build}; do
+      substituteInPlace $f  \
+        --replace "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl" "${docbook5_xsl}/share/xml/docbook-xsl-ns/manpages/docbook.xsl"
     done
+  '' +
+    # I don't know what's going on but docbook5 examples don't have `xmlns:db`
+    # and I found that dropping the `:db` part fixes manpage generation,
+    # especially by removing space/indent issues that were ugly but also
+    # managed to adds spaces before the command char ('.') resulting
+    # in raw groff commands in the output :/.
+  ''
+    sed -i 's,xmlns:db,xmlns,' doc/*xml
   '';
 
-  # Disable idn usage w/musl: https://github.com/iputils/iputils/pull/111
-  makeFlags = optional stdenv.hostPlatform.isMusl "USE_IDN=no";
-
-  nativeBuildInputs = [ libxslt.bin ];
-  buildInputs = [ libcap nettle ]
-    ++ optional (!stdenv.hostPlatform.isMusl) libidn2
-    ++ optional withNinfod openssl; # TODO: Build with nettle
-
-  buildFlags = "man all" + optionalString withNinfod " ninfod";
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/man/man8
-
-    for tool in arping clockdiff ping rarpd rdisc tftpd tracepath traceroute6; do
-      cp $tool $out/bin/
-      cp doc/$tool.8 $out/share/man/man8/
-    done
-
-    # TODO: Requires kernel module pg3
-    cp ipg $out/bin/
-    cp doc/pg3.8 $out/share/man/man8/
-  '' + optionalString withNinfod ''
-    cp ninfod/ninfod $out/bin/
-    cp doc/ninfod.8 $out/share/man/man8/
-  '';
+  nativeBuildInputs = [ meson ninja libxslt.bin pkgconfig gettext libcap docbook5 docbook5_xsl ];
+  buildInputs = [ libcap nettle openssl libgcrypt ]
+    ++ optional (!stdenv.hostPlatform.isMusl) libidn2;
 
   meta = {
     homepage = https://github.com/iputils/iputils;
diff --git a/pkgs/os-specific/linux/iputils/timespec.patch b/pkgs/os-specific/linux/iputils/timespec.patch
new file mode 100644
index 000000000000..a6de4c8887b9
--- /dev/null
+++ b/pkgs/os-specific/linux/iputils/timespec.patch
@@ -0,0 +1,32 @@
+From b93f74990440a9fdde0238a262839c4f87b4a449 Mon Sep 17 00:00:00 2001
+From: Will Dietz <w@wdtz.org>
+Date: Sun, 24 Mar 2019 13:40:16 -0500
+Subject: [PATCH] tracepath: include fix
+
+---
+ tracepath.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/tracepath.c b/tracepath.c
+index a72fbcb..fc2247a 100644
+--- a/tracepath.c
++++ b/tracepath.c
+@@ -12,6 +12,7 @@
+ #include <arpa/inet.h>
+ #include <errno.h>
+ #include <limits.h>
++#include <sys/time.h>
+ #include <linux/errqueue.h>
+ #include <linux/icmp.h>
+ #include <linux/icmpv6.h>
+@@ -23,7 +24,6 @@
+ #include <stdlib.h>
+ #include <string.h>
+ #include <sys/socket.h>
+-#include <sys/time.h>
+ #include <sys/uio.h>
+ #include <unistd.h>
+ 
+-- 
+2.21.GIT
+
