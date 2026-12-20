From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd: simplify build flags and bootstrap tools
Date: Sun, 20 Dec 2026 21:05:26 +0000
Message-ID: <605210.patch.53d1639032ab@nixpkgs.nixlore.dev>
In-Reply-To: <605210@nixpkgs.nixlore.dev>
References: <605210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605210/commits/53d1639032ab45ef06411e8ea35b24a71c416754
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handle library prerequisites in the setup hook and pass installation
modes through make flags instead of patching individual Makefiles.

Drop redundant build inputs and build boot-config and boot-ctags
using their upstream Makefiles.

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../bsd/openbsd/pkgs/boot-config.nix          | 25 +++++++++----------
 .../bsd/openbsd/pkgs/boot-ctags.nix           | 19 +++-----------
 .../openbsd/pkgs/compat/include/sys/dirent.h  |  5 ++++
 .../bsd/openbsd/pkgs/dhcpleased.nix           |  4 ---
 pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix   |  4 ---
 pkgs/os-specific/bsd/openbsd/pkgs/login.nix   |  8 +-----
 .../bsd/openbsd/pkgs/login_passwd.nix         |  8 ++----
 .../pkgs/openbsdSetupHook/setup-hook.sh       |  7 ++++--
 .../bsd/openbsd/pkgs/passwd/package.nix       | 17 +++----------
 pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix   |  8 +-----
 pkgs/os-specific/bsd/openbsd/pkgs/ps.nix      |  4 ---
 .../os-specific/bsd/openbsd/pkgs/shutdown.nix |  4 +--
 pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix  |  6 -----
 pkgs/os-specific/bsd/openbsd/pkgs/snmp.nix    |  8 +-----
 pkgs/os-specific/bsd/openbsd/pkgs/snmpd.nix   |  4 ---
 .../bsd/openbsd/pkgs/snmpd_metrics.nix        |  7 +-----
 pkgs/os-specific/bsd/openbsd/pkgs/su.nix      |  8 ++----
 pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix |  2 --
 pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix  |  4 ---
 pkgs/os-specific/bsd/openbsd/pkgs/wall.nix    |  5 +---
 20 files changed, 39 insertions(+), 118 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/boot-config.nix b/pkgs/os-specific/bsd/openbsd/pkgs/boot-config.nix
index 23bd63e6d1ac..357e7afef270 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/boot-config.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/boot-config.nix
@@ -1,9 +1,9 @@
 {
-  mkDerivation,
   lib,
+  mkDerivation,
   flex,
   byacc,
-  compatHook,
+  compat,
 }:
 mkDerivation {
   path = "usr.sbin/config";
@@ -11,22 +11,21 @@ mkDerivation {
   extraNativeBuildInputs = [
     flex
     byacc
-    compatHook
   ];
 
+  buildInputs = [ compat ];
+
+  # Only the kernel configuration generator is needed during bootstrap.
   postPatch = ''
-    rm $BSDSRCDIR/usr.sbin/config/ukc.c
-    rm $BSDSRCDIR/usr.sbin/config/ukcutil.c
-    rm $BSDSRCDIR/usr.sbin/config/cmd.c
-    rm $BSDSRCDIR/usr.sbin/config/exec_elf.c
+    substituteInPlace usr.sbin/config/Makefile \
+      --replace-fail "ukc.c misc.c ukcutil.c cmd.c" "misc.c" \
+      --replace-fail "SRCS+=  exec_elf.c" ""
   '';
 
-  buildPhase = ''
-    for f in *.l; do flex $f; done
-    for f in *.y; do yacc -H ''${f%.y}.h $f; done
-    for f in *.c; do $CC -I$TMP/include -DMAKE_BOOTSTRAP -c $f; done
-    $CC *.o -o config
-  '';
+  makeFlags = [
+    "CPPFLAGS=-DMAKE_BOOTSTRAP"
+    "LDADD="
+  ];
 
   meta.platforms = lib.platforms.linux;
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix b/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix
index e4bf4607da47..23edd03d3cdf 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/boot-ctags.nix
@@ -1,25 +1,12 @@
 {
-  mkDerivation,
   lib,
-  flex,
-  byacc,
-  compatHook,
+  mkDerivation,
+  compat,
 }:
 mkDerivation {
   path = "usr.bin/ctags";
 
-  extraNativeBuildInputs = [
-    flex
-    byacc
-    compatHook
-  ];
-
-  buildPhase = ''
-    for f in *.l; do flex $f; done
-    for f in *.y; do yacc -H ''${f%.y}.h $f; done
-    for f in *.c; do $CC -I$TMP/include -DMAKE_BOOTSTRAP -c $f; done
-    $CC *.o -o ctags
-  '';
+  buildInputs = [ compat ];
 
   meta.platforms = lib.platforms.linux;
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/dirent.h b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/dirent.h
index d66bbdf7b613..52fc08074878 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/dirent.h
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/compat/include/sys/dirent.h
@@ -1 +1,6 @@
 #include <dirent.h>
+#include <limits.h>
+
+#ifndef MAXNAMLEN
+#define MAXNAMLEN NAME_MAX
+#endif
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
index 5431e89c6c2a..52fba8cabc08 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dhcpleased.nix
@@ -6,10 +6,6 @@
 mkDerivation {
   path = "sbin/dhcpleased";
 
-  postPatch = ''
-    sed -i 's/DPADD/#DPADD/' $BSDSRCDIR/sbin/dhcpleased/Makefile
-  '';
-
   buildInputs = [ libevent ];
   extraNativeBuildInputs = [ byacc ];
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix b/pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix
index 7ba6460d6bcd..9151044c72a0 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/dmesg.nix
@@ -1,8 +1,4 @@
 { mkDerivation }:
 mkDerivation {
   path = "sbin/dmesg";
-
-  postPatch = ''
-    sed -i /DPADD/d $BSDSRCDIR/sbin/dmesg/Makefile
-  '';
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/login.nix b/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
index 79204735387b..3b25577225a5 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
@@ -1,12 +1,6 @@
-{
-  mkDerivation,
-  libutil,
-}:
+{ mkDerivation }:
 mkDerivation {
   path = "usr.bin/login";
-  buildInputs = [
-    libutil
-  ];
 
   meta.mainProgram = "login";
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix
index 20a37e33a4ab..8d1f1841a63e 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/login_passwd.nix
@@ -1,10 +1,6 @@
-{
-  mkDerivation,
-}:
+{ mkDerivation }:
 mkDerivation {
   path = "libexec/login_passwd";
 
-  postPatch = ''
-    sed -i 's/4555/0555/' $BSDSRCDIR/libexec/login_passwd/Makefile
-  '';
+  makeFlags = [ "BINMODE=0555" ];
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh b/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh
index 64922a2049df..7b52e1b51b20 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/openbsdSetupHook/setup-hook.sh
@@ -4,8 +4,11 @@ addOpenBSDMakeFlags() {
   # Variables are used to declare dependencies, but we handle them with cc-wrapper
   prependToVar makeFlags "CRTBEGIN="
   prependToVar makeFlags "CRTEND="
-  prependToVar makeFlags "LIBCRT0="
-  prependToVar makeFlags "LIBC="
+  prependToVar makeFlags "LIBAGENTX="
+  prependToVar makeFlags "LIBEVENT="
+  prependToVar makeFlags "LIBKVM="
+  prependToVar makeFlags "LIBRPCSVC="
+  prependToVar makeFlags "LIBTLS="
 }
 
 fixOpenBSDInstallDirs() {
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix
index 2e8f2f30c37e..1d93e0dca9f6 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/passwd/package.nix
@@ -1,21 +1,10 @@
-{
-  lib,
-  mkDerivation,
-  librpcsvc,
-  libutil,
-}:
+{ lib, mkDerivation }:
 mkDerivation {
   path = "usr.bin/passwd";
   extraPaths = [ "usr.bin/chpass" ];
-  buildInputs = [
-    librpcsvc
-    libutil
-  ];
 
-  # The system supplies setuid wrappers and pwd_mkdb is packaged separately.
-  postPatch = ''
-    sed -i -e '/^BINMODE=/d' -e '/^DPADD/d' $BSDSRCDIR/usr.bin/passwd/Makefile
-  '';
+  # The system supplies the setuid wrapper.
+  makeFlags = [ "BINMODE=0555" ];
 
   meta = {
     description = "OpenBSD password-changing utility";
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix
index f54baf19c2c3..c2bdc355d668 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pkill.nix
@@ -1,10 +1,4 @@
-{
-  mkDerivation,
-}:
+{ mkDerivation }:
 mkDerivation {
   path = "usr.bin/pkill";
-
-  postPatch = ''
-    sed -i /DPADD/d $BSDSRCDIR/usr.bin/pkill/Makefile
-  '';
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix b/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix
index c6afa3fe9f17..b214bbdab01c 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/ps.nix
@@ -1,8 +1,4 @@
 { mkDerivation }:
 mkDerivation {
   path = "bin/ps";
-
-  postPatch = ''
-    sed -i /DPADD/d $BSDSRCDIR/bin/ps/Makefile
-  '';
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix b/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
index 7dd7125a8823..a4d53f36627d 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/shutdown.nix
@@ -6,9 +6,9 @@
 mkDerivation {
   path = "sbin/shutdown";
 
-  postPatch = ''
-    sed -i 's/4550/0550/' $BSDSRCDIR/sbin/shutdown/Makefile
+  makeFlags = [ "BINMODE=0550" ];
 
+  postPatch = ''
     substituteInPlace $BSDSRCDIR/sbin/shutdown/pathnames.h \
       --replace-fail /sbin/halt ${reboot}/bin/halt \
       --replace-fail /sbin/reboot ${reboot}/bin/reboot \
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
index aa74b40de9e2..0823eb2288f5 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/slaacd.nix
@@ -1,15 +1,9 @@
 {
   mkDerivation,
   libevent,
-  byacc,
 }:
 mkDerivation {
   path = "sbin/slaacd";
 
-  postPatch = ''
-    sed -i 's/DPADD/#DPADD/' $BSDSRCDIR/sbin/slaacd/Makefile
-  '';
-
   buildInputs = [ libevent ];
-  extraNativeBuildInputs = [ byacc ];
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/snmp.nix b/pkgs/os-specific/bsd/openbsd/pkgs/snmp.nix
index e736ee5a0a7c..fd181f83ce32 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/snmp.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/snmp.nix
@@ -2,18 +2,12 @@
   lib,
   mkDerivation,
   libressl,
-  libutil,
 }:
 
 mkDerivation {
   path = "usr.bin/snmp";
 
-  buildInputs = [
-    libressl
-    libutil
-  ];
-
-  makeFlags = [ "DPADD=" ];
+  buildInputs = [ libressl ];
 
   meta = {
     description = "Simple Network Management Protocol (SNMP) client";
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/snmpd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/snmpd.nix
index 9a79b460b8c9..1a7fd36ef8dc 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/snmpd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/snmpd.nix
@@ -4,7 +4,6 @@
   byacc,
   libevent,
   libressl,
-  libutil,
   snmp_mibs,
   snmpd_metrics,
 }:
@@ -17,11 +16,8 @@ mkDerivation {
   buildInputs = [
     libevent
     libressl
-    libutil
   ];
 
-  makeFlags = [ "DPADD=" ];
-
   # OpenBSD's yacc includes these headers in generated parsers.
   env.NIX_CFLAGS_COMPILE = "-include stdlib.h -include string.h";
 
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/snmpd_metrics.nix b/pkgs/os-specific/bsd/openbsd/pkgs/snmpd_metrics.nix
index 90281b69eccc..c0abf4d70a1b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/snmpd_metrics.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/snmpd_metrics.nix
@@ -3,7 +3,6 @@
   mkDerivation,
   libagentx,
   libevent,
-  libkvm,
 }:
 
 mkDerivation {
@@ -12,13 +11,9 @@ mkDerivation {
   buildInputs = [
     libagentx
     libevent
-    libkvm
   ];
 
-  makeFlags = [
-    "BINDIR=$(out)/libexec/snmpd"
-    "DPADD=" # The libraries come from buildInputs.
-  ];
+  makeFlags = [ "BINDIR=$(out)/libexec/snmpd" ];
 
   meta = {
     description = "OpenBSD AgentX subagent for system and network metrics";
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/su.nix b/pkgs/os-specific/bsd/openbsd/pkgs/su.nix
index d25db35d3e51..935de8d09038 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/su.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/su.nix
@@ -1,12 +1,8 @@
-{
-  mkDerivation,
-}:
+{ mkDerivation }:
 mkDerivation {
   path = "usr.bin/su";
 
-  postPatch = ''
-    sed -i /BINMODE/d $BSDSRCDIR/usr.bin/su/Makefile
-  '';
+  makeFlags = [ "BINMODE=0555" ];
 
   meta.mainProgram = "su";
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix b/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
index 291303aceb94..3fa0f8e9cfb8 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/syslogd.nix
@@ -12,8 +12,6 @@ mkDerivation {
   ];
 
   postPatch = ''
-    sed -i /DPADD/d $BSDSRCDIR/usr.sbin/syslogd/syslogd/Makefile
-
     # NetBSD make otherwise mistakes the source directories for built executables.
     for program in syslogd syslogd-parent; do
       echo ".NOPATH: $program" >> "$BSDSRCDIR/usr.sbin/syslogd/$program/Makefile"
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix b/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix
index 6b8d54cd851d..ade24b6f966a 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/vmstat.nix
@@ -1,8 +1,4 @@
 { mkDerivation }:
 mkDerivation {
   path = "usr.bin/vmstat";
-
-  postPatch = ''
-    sed -i /DPADD/d $BSDSRCDIR/usr.bin/vmstat/Makefile
-  '';
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix b/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix
index a579efb9a8d5..164d82fbeae7 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/wall.nix
@@ -2,8 +2,5 @@
 mkDerivation {
   path = "usr.bin/wall";
 
-  postPatch = ''
-    sed -i /BINMODE/d $BSDSRCDIR/usr.bin/wall/Makefile
-    sed -i /BINGRP/d $BSDSRCDIR/usr.bin/wall/Makefile
-  '';
+  makeFlags = [ "BINMODE=0555" ];
 }
