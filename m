From: "Alexei Boronine" <alexei@boronine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix Darwin shebang issue in buildPerlModule
Date: Sat, 23 Mar 2019 02:36:03 +0000
Message-ID: <58158.patch.c7605c9dab60@nixpkgs.nixlore.dev>
In-Reply-To: <58158@nixpkgs.nixlore.dev>
References: <58158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58158/commits/c7605c9dab60ad6acac84ffc64435aeef9717341
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../perl-modules/generic/builder.sh           | 28 +++++++------------
 pkgs/top-level/perl-packages.nix              |  1 -
 2 files changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/perl-modules/generic/builder.sh b/pkgs/development/perl-modules/generic/builder.sh
index b833ceb3cab0..7f16350d3f0c 100644
--- a/pkgs/development/perl-modules/generic/builder.sh
+++ b/pkgs/development/perl-modules/generic/builder.sh
@@ -1,32 +1,24 @@
 source $stdenv/setup
 
-PERL5LIB="$PERL5LIB${PERL5LIB:+:}$out/lib/perl5/site_perl"
-
-perlFlags=
-for i in $(IFS=:; echo $PERL5LIB); do
-    perlFlags="$perlFlags -I$i"
-done
+export PERL5LIB="$PERL5LIB${PERL5LIB:+:}$out/lib/perl5/site_perl"
 
 oldPreConfigure="$preConfigure"
 preConfigure() {
-
     eval "$oldPreConfigure"
 
-    find . | while read fn; do
-        if test -f "$fn"; then
-            first=$(dd if="$fn" count=2 bs=1 2> /dev/null)
-            if test "$first" = "#!"; then
-                echo "patching $fn..."
-                sed -i "$fn" -e "s|^#\!\(.*[ /]perl.*\)$|#\!\1$perlFlags|"
-            fi
-        fi
-    done
-
     perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$perl/bin/perl\"
 }
 
-
 postFixup() {
+    if test -d "$out/bin"; then
+        fileList="$(find "$out/bin")"
+        echo "$fileList" | while read fn; do
+            if test -f "$fn"; then
+                wrapProgram "$fn" --prefix PERL5LIB : "$PERL5LIB"
+            fi
+        done
+    fi
+
     # If a user installs a Perl package, she probably also wants its
     # dependencies in the user environment (since Perl modules don't
     # have something like an RPATH, so the only way to find the
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d4f86dd02180..505401975e2f 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -49,7 +49,6 @@ let
   */
   makeFullPerlPath = deps: makePerlPath (stdenv.lib.misc.closePropagation deps);
 
-
   ack = buildPerlPackage rec {
     name = "ack-2.24";
     src = fetchurl {
