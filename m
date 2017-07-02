From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] i3: distribute documentation & manpages
Date: Sun, 02 Jul 2017 23:24:44 +0000
Message-ID: <27068.patch.d9eb68c6e067@nixpkgs.nixlore.dev>
In-Reply-To: <27068@nixpkgs.nixlore.dev>
References: <27068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27068/commits/d9eb68c6e067fe3b709e523a6fc26d1db72d9220
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/default.nix            | 27 +++++++++++--------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
index a4eb850f9390..3d9336b2535b 100644
--- a/pkgs/applications/window-managers/i3/default.nix
+++ b/pkgs/applications/window-managers/i3/default.nix
@@ -1,7 +1,9 @@
-{ fetchurl, stdenv, which, pkgconfig, makeWrapper, libxcb, xcbutilkeysyms
-, xcbutil, xcbutilwm, xcbutilxrm, libstartup_notification, libX11, pcre, libev
-, yajl, xcb-util-cursor, coreutils, perl, pango, perlPackages, libxkbcommon
-, xorgserver, xvfb_run, symlinkJoin, configFile ? null }:
+{ stdenv, fetchurl, which, pkgconfig, makeWrapper, distributeManpages
+, libxcb, xcbutilkeysyms, xcbutil, xcbutilwm, xcbutilxrm, symlinkJoin
+, libstartup_notification, libX11, pcre, libev, yajl, xcb-util-cursor
+, coreutils, perl, pango, perlPackages, libxkbcommon, xorgserver, xvfb_run
+, configFile ? null
+}:
 
 let
   version = "4.13";
@@ -32,6 +34,16 @@ let
       patchShebangs .
     '';
 
+    postInstall = ''
+      wrapProgram "$out/bin/i3-save-tree" --prefix PERL5LIB ":" "$PERL5LIB"
+      for program in $out/bin/i3-sensible-*; do
+        sed -i 's/which/command -v/' $program
+      done
+      # docs & manpages
+      install -Dm644 --target-directory $out/share/doc/i3/html docs/*
+      ${distributeManpages} man $out/share
+    '';
+
     # Tests have been failing (at least for some people in some cases)
     # and have been disabled until someone wants to fix them. Some
     # initial digging uncovers that the tests call out to `git`, which
@@ -46,13 +58,6 @@ let
       ! grep -q '^not ok' testcases/latest/complete-run.log
     '';
 
-    postInstall = ''
-      wrapProgram "$out/bin/i3-save-tree" --prefix PERL5LIB ":" "$PERL5LIB"
-      for program in $out/bin/i3-sensible-*; do
-        sed -i 's/which/command -v/' $program
-      done
-    '';
-
     separateDebugInfo = true;
 
     meta = with stdenv.lib; {
