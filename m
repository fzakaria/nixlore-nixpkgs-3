From: "Alexei Boronine" <alexei@boronine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix pkgs.biber for Darwin
Date: Tue, 28 May 2019 13:15:17 +0000
Message-ID: <62156.patch.f3262e2fb506@nixpkgs.nixlore.dev>
In-Reply-To: <62156@nixpkgs.nixlore.dev>
References: <62156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62156/commits/f3262e2fb5068788cf5e2124962977f603fc9447
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../perl-modules/generic/builder.sh           | 22 ++++++++++++-------
 .../perl-modules/generic/default.nix          | 17 ++++++++++----
 pkgs/tools/typesetting/biber/default.nix      |  1 +
 3 files changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/perl-modules/generic/builder.sh b/pkgs/development/perl-modules/generic/builder.sh
index e05cd07708d7..7a792c482328 100644
--- a/pkgs/development/perl-modules/generic/builder.sh
+++ b/pkgs/development/perl-modules/generic/builder.sh
@@ -12,21 +12,27 @@ preConfigure() {
 
     eval "$oldPreConfigure"
 
-    find . | while read fn; do
-        if test -f "$fn"; then
-            first=$(dd if="$fn" count=2 bs=1 2> /dev/null)
-            if test "$first" = "#!"; then
-                echo "patching $fn..."
-                sed -i "$fn" -e "s|^#\!\(.*[ /]perl.*\)$|#\!\1$perlFlags|"
+    if test -z "$doUseWrapper"; then
+        find . | while read fn; do
+            if test -f "$fn"; then
+                first=$(dd if="$fn" count=2 bs=1 2> /dev/null)
+                if test "$first" = "#!"; then
+                    echo "patching $fn..."
+                    sed -i "$fn" -e "s|^#\!\(.*[ /]perl.*\)$|#\!\1$perlFlags|"
+                fi
             fi
-        fi
-    done
+        done
+    fi
 
     perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$fullperl/bin/perl\"
 }
 
 
 postFixup() {
+    if test -n "$doUseWrapper"; then
+        wrapProgram "$fn" --prefix PERL5LIB : "$PERL5LIB"
+    fi
+
     # If a user installs a Perl package, she probably also wants its
     # dependencies in the user environment (since Perl modules don't
     # have something like an RPATH, so the only way to find the
diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
index 3a28c50be39a..1fded0660d66 100644
--- a/pkgs/development/perl-modules/generic/default.nix
+++ b/pkgs/development/perl-modules/generic/default.nix
@@ -1,6 +1,14 @@
-{ lib, stdenv, perl, buildPerl, toPerlModule }:
-
-{ buildInputs ? [], nativeBuildInputs ? [], name, ... } @ attrs:
+{ lib, stdenv, perl, buildPerl, toPerlModule, makeWrapper }:
+
+{ buildInputs ? [], nativeBuildInputs ? [], doUseWrapper ? false, name, ... } @ attrs:
+# By default, executables produced by this function use the shebang as a way of injecting
+# dependent module paths. This can go over the shebang character limit which results
+# in the shebang being ignored. On Darwin, the limit appears to be 512 characters.
+#
+# See: https://github.com/boronine/shebang-test
+#
+# Use `doUseWrapper = true` to enable an alternative `makeWrapper` method of injecting
+# dependent module paths.
 
 toPerlModule(stdenv.mkDerivation (
   (
@@ -37,7 +45,8 @@ toPerlModule(stdenv.mkDerivation (
     name = "perl${perl.version}-${name}";
     builder = ./builder.sh;
     buildInputs = buildInputs ++ [ perl ];
-    nativeBuildInputs = nativeBuildInputs ++ [ (perl.dev or perl) ];
+    nativeBuildInputs = nativeBuildInputs ++ [ (perl.dev or perl) makeWrapper ];
     fullperl = buildPerl;
+    inherit doUseWrapper;
   }
 ))
diff --git a/pkgs/tools/typesetting/biber/default.nix b/pkgs/tools/typesetting/biber/default.nix
index 4b7d19b790dc..895dd802c7b8 100644
--- a/pkgs/tools/typesetting/biber/default.nix
+++ b/pkgs/tools/typesetting/biber/default.nix
@@ -6,6 +6,7 @@ in
 
 perlPackages.buildPerlModule rec {
   name = "biber-${version}";
+  doUseWrapper = true;
   inherit (biberSource) version;
 
   src = "${biberSource}/source/bibtex/biber/biblatex-biber.tar.gz";
