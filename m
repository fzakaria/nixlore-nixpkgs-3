From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 2.2.0 -> 2.3.0
Date: Fri, 27 May 2016 10:07:22 +0000
Message-ID: <15596.c222109882@nixpkgs.nixlore.dev>
In-Reply-To: <15596@nixpkgs.nixlore.dev>
References: <15596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15596#issuecomment-222109882
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is how to fix the tests on linux

``` diff
diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
index 6dd8d52..0061a04 100644
--- a/pkgs/shells/fish/default.nix
+++ b/pkgs/shells/fish/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, coreutils, utillinux,
   nettools, kbd, bc, which, gnused, gnugrep,
   nettools, kbd, bc, which, gnused, gnugrep,
   groff, man-db, glibc, libiconv, pcre2,
-  gettext, ncurses, python
+  gettext, ncurses, python, vim, glibcLocales
 }:

 with stdenv.lib;
@@ -27,6 +27,37 @@ stdenv.mkDerivation rec {
     python which groff gettext
   ] ++ optional (!stdenv.isDarwin) man-db;

+  postPatch = ''
+    # /bin/{echo,ls} do not exist, but /bin/sh will
+    # These executables are tested for their executable bit, never executed
+    sed -e "s!/bin/\(echo\|ls\)!/bin/sh!" -i src/fish_tests.cpp tests/test6.in
+
+    # Really use our wicked PATH.
+    sed -i '/highlight_shell/ s/env_vars_snapshot_t(/&env_vars_snapshot_t::highlighting_keys/' src/fish_tests.cpp
+
+    sed -e 's|xxd |${vim}/bin/xxd |' -i tests/*.in
+
+    # Do not assume `-e /bin/echo`.
+    sed -e 's|/bin/echo |command echo |' -i tests/test1.in
+
+  '' + optionalString stdenv.isLinux ''
+    sed -e "s| ul| ${utillinux}/bin/ul|" \
+        -i "share/functions/__fish_print_help.fish"
+    for cur in share/functions/*.fish; do
+      sed -e "s|/usr/bin/getent|${glibc.bin}/bin/getent|" -i "$cur"
+    done
+  '';
+
+  doCheck = true;
+  TERM = "xterm";
+  TERMINFO = "${ncurses}/share/terminfo";
+  LC_ALL = "en_US.UTF-8";
+  LOCALE_ARCHIVE = stdenv.lib.optionalString stdenv.isLinux
+    "${glibcLocales}/lib/locale/locale-archive";
+  checkPhase = ''
+    make test HOME=$TMPDIR
+  '';
+
   postInstall = ''
     sed -r "s|command grep|command ${gnugrep}/bin/grep|" \
         -i "$out/share/fish/functions/grep.fish"
@@ -54,14 +88,6 @@ stdenv.mkDerivation rec {
     sed -e "s|clear;|${ncurses.out}/bin/clear;|" \
         -i "$out/share/fish/functions/fish_default_key_bindings.fish" \

-  '' + optionalString stdenv.isLinux ''
-    sed -e "s| ul| ${utillinux}/bin/ul|" \
-        -i "$out/share/fish/functions/__fish_print_help.fish"
-    for cur in $out/share/fish/functions/*.fish; do
-      sed -e "s|/usr/bin/getent|${glibc.bin}/bin/getent|" \
-          -i "$cur"
-    done
-
   '' + optionalString (!stdenv.isDarwin) ''
     sed -i "s|(hostname\||(${nettools}/bin/hostname\||"           \
            "$out/share/fish/functions/fish_prompt.fish"
```
