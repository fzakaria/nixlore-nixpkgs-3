From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fish: fix the fish_config tool
Date: Sat, 05 Aug 2017 20:28:53 +0000
Message-ID: <27971.patch.b7290a283aec@nixpkgs.nixlore.dev>
In-Reply-To: <27971@nixpkgs.nixlore.dev>
References: <27971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27971/commits/b7290a283aec78fb3bc4d9e0124b16801bb506b6
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It requires a python interpreter to work.
---
 pkgs/shells/fish/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
index c328329bb265..9da7e407e16e 100644
--- a/pkgs/shells/fish/default.nix
+++ b/pkgs/shells/fish/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, coreutils, utillinux,
   nettools, kbd, bc, which, gnused, gnugrep,
   groff, man-db, glibc, libiconv, pcre2,
-  gettext, ncurses, python
+  gettext, ncurses, python3
 
   , writeText
 
   , useOperatingSystemEtc ? true
-  
+
 }:
 
 with stdenv.lib;
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
   # Python: Autocompletion generated from manpages and config editing
   propagatedBuildInputs = [
     coreutils gnugrep gnused bc
-    python groff gettext
+    python3 groff gettext
   ] ++ optional (!stdenv.isDarwin) man-db;
 
   postInstall = ''
@@ -132,8 +132,10 @@ stdenv.mkDerivation rec {
            "$out/share/fish/functions/__fish_print_help.fish"
     sed -i "s|/sbin /usr/sbin||" \
            "$out/share/fish/functions/__fish_complete_subcommand_root.fish"
-    sed -e "s|clear;|${ncurses.out}/bin/clear;|" \
-        -i "$out/share/fish/functions/fish_default_key_bindings.fish" \
+    sed -e "s|clear;|${getBin ncurses}/bin/clear;|" \
+        -i "$out/share/fish/functions/fish_default_key_bindings.fish"
+    sed -e "s|python3|${getBin python3}/bin/python3|" \
+        -i $out/share/fish/functions/{__fish_config_interactive.fish,fish_config.fish,fish_update_completions.fish}
 
   '' + optionalString stdenv.isLinux ''
     sed -e "s| ul| ${utillinux}/bin/ul|" \
