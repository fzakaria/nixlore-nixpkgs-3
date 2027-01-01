From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] nethack: Fix cross compiling and various updates
Date: Fri, 01 Jan 2027 09:53:03 +0000
Message-ID: <610097.patch.0c01361982e3@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/0c01361982e3a327d26dc25a8aa49ea842baa2cb
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We get nethack to start building with libuuid which I understand is
useful for save games and bones files. This is a bit tricky since the
build system attempts to detect libuuid and the method that it uses to
do so won't work with nix. So, what we do is we add libuuid to
buildInputs and then hack the build scripts so that they no longer
attempt to find libuuid. Previously, the fallback in that case would be
to skip libuuid - but we hack it to instead default to using it. If this
were to break in the future, builds would fail as opposed to defaulting
to skipping it again.

We change how the makedefs, dlb, and tilemap programs are installed.
Previously, we'd always install them when not cross-compiling into
$out/libexec/nethack/. These programs are useful when cross compiling
but I don't think are needed when just playing the game - so always
including them bloats the closure size. Instead, we only install them if
the "includeTools" option is set. We then set this when we need to build
a native version when cross compiling but leave it unset otherwise. The
result should be that we have a smaller closure size for the native
install. The downside is that we may have to build nethack an extra time
when cross compiling - since the version of nethack that includes the
tools won't be in the nixpkgs cache. I think this is a reasonable
tradeoff to reduce the closure size for most users.

We also update our patches to the build scripts to find "ranlib" when
cross compiling.

(cherry picked from commit 90ae502081540040b80cbe273b38d574e2f05e7e)
---
 pkgs/by-name/ne/nethack/package.nix | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
index 3aba1fdb900a..ccb8f1f46552 100644
--- a/pkgs/by-name/ne/nethack/package.nix
+++ b/pkgs/by-name/ne/nethack/package.nix
@@ -15,6 +15,7 @@
   libxext,
   libxpm,
   libxft,
+  libuuid,
   fontconfig,
   bdftopcf,
   mkfontdir,
@@ -25,6 +26,7 @@
   qt5,
   copyDesktopItems,
   makeDesktopItem,
+  includeTools ? false, # Used during cross compiling to build tool programs
 }:
 
 let
@@ -50,6 +52,8 @@ let
     "${font-misc-misc}/share/fonts/X11/misc"
     "${font-adobe-75dpi}/share/fonts/X11/75dpi"
   ];
+
+  buildNethack = buildPackages.nethack.override { includeTools = true; };
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -71,6 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     ncurses
+    libuuid
   ]
   ++ lib.optionals x11Mode [
     libxaw
@@ -144,7 +149,15 @@ stdenv.mkDerivation (finalAttrs: {
     sed -e '/define CHDIR/d' \
         -i include/config.h
     sed -e 's,AR=.*,AR := $(AR) rcu,' \
+      -e 's,RANLIB=.*,RANLIB := $(RANLIB),' \
       -i nhlua/lua/src/Makefile
+    # The check for libuuid doesn't work on nix, so, we skip it by
+    # changing the NO_NHUUID test to fail. We then enable support
+    # for libuuid by setting WANT_NHUUID=1 in the else condition.
+    sed \
+      -e 's,ifneq "$(NO_NHUUID)" "1",ifeq "$(NO_NHUUID)" "dummy",' \
+      -e 's,WANT_NHUUID=0,WANT_NHUUID=1,' \
+      -i sys/unix/hints/linux.501
     ${lib.optionalString qtMode ''
       sed \
         -e 's,^QTDIR *=.*,QTDIR=${qt5.qtbase.dev},' \
@@ -163,9 +176,10 @@ stdenv.mkDerivation (finalAttrs: {
       ''
         sed \
           -e 's, ../util/makedefs,,' \
-          -e 's,\t../util/makedefs,\t${buildPackages.nethack}/libexec/nethack/makedefs,' \
-          -e 's,\t../util/dlb,\t${buildPackages.nethack}/libexec/nethack/dlb,' \
-          -e 's,../util/dlb cf nhdat,${buildPackages.nethack}/libexec/nethack/dlb cf nhdat,' \
+          -e 's,\t../util/makedefs,\t${buildNethack}/libexec/nethack/makedefs,' \
+          -e 's,\t../util/dlb,\t${buildNethack}/libexec/nethack/dlb,' \
+          -e 's,../util/dlb cf nhdat,${buildNethack}/libexec/nethack/dlb cf nhdat,' \
+          -e 's,\./tilemap,${buildNethack}/libexec/nethack/tilemap,' \
           -e 's,pkg-config,$(PKG_CONFIG),' \
           -i sys/unix/Makefile.*
         sed \
@@ -234,9 +248,10 @@ stdenv.mkDerivation (finalAttrs: {
     chmod +x $out/bin/nethack
     ${lib.optionalString x11Mode "mv $out/bin/nethack $out/bin/nethack-x11"}
     ${lib.optionalString qtMode "mv $out/bin/nethack $out/bin/nethack-qt"}
-    ${lib.optionalString (!x11Mode && !qtMode && (stdenv.buildPlatform == stdenv.hostPlatform)) ''
+    ${lib.optionalString includeTools ''
       install -Dm 555 util/makedefs -t $out/libexec/nethack/
       install -Dm 555 util/dlb -t $out/libexec/nethack/
+      install -Dm 555 util/tilemap -t $out/libexec/nethack/
     ''}
   '';
 
@@ -265,7 +280,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://nethack.org/";
     license = lib.licenses.ngpl;
     platforms = lib.platforms.unix;
-    broken = stdenv.buildPlatform != stdenv.hostPlatform;
     maintainers = with lib.maintainers; [ olduser101 ];
     mainProgram =
       if x11Mode then
