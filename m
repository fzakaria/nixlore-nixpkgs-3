From: "Alexei Boronine" <alexei@boronine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix pkgs.biber for Darwin
Date: Sat, 24 Feb 2018 17:27:41 +0000
Message-ID: <35477.patch.d7183ca28504@nixpkgs.nixlore.dev>
In-Reply-To: <35477@nixpkgs.nixlore.dev>
References: <35477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35477/commits/d7183ca285044fc52b0738554188162630af7481
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../perl-modules/generic/builder_wrap.sh      | 46 +++++++++++++++++++
 .../perl-modules/generic/default.nix          | 36 +++++++++++----
 pkgs/tools/typesetting/biber/default.nix      |  1 +
 3 files changed, 74 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/perl-modules/generic/builder_wrap.sh

diff --git a/pkgs/development/perl-modules/generic/builder_wrap.sh b/pkgs/development/perl-modules/generic/builder_wrap.sh
new file mode 100644
index 000000000000..30e9b540a509
--- /dev/null
+++ b/pkgs/development/perl-modules/generic/builder_wrap.sh
@@ -0,0 +1,46 @@
+source $stdenv/setup
+
+PERL5LIB="$PERL5LIB${PERL5LIB:+:}$out/lib/perl5/site_perl"
+
+perlFlags=
+for i in $(IFS=:; echo $PERL5LIB); do
+    perlFlags="$perlFlags -I$i"
+done
+
+oldPreConfigure="$preConfigure"
+preConfigure() {
+
+    eval "$oldPreConfigure"
+
+    perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$perl/bin/perl\"
+}
+
+
+postFixup() {
+    if test -d "$out/bin"; then
+        fileList="$(find "$out/bin")"
+        echo "$fileList" | while read fn; do
+            if test -f "$fn"; then
+                wrapProgram "$fn" --prefix PERL5LIB : "$PERL5LIB"
+            fi
+        done
+    fi
+
+    # If a user installs a Perl package, she probably also wants its
+    # dependencies in the user environment (since Perl modules don't
+    # have something like an RPATH, so the only way to find the
+    # dependencies is to have them in the PERL5LIB variable).
+    if test -e $out/nix-support/propagated-build-inputs; then
+        ln -s $out/nix-support/propagated-build-inputs $out/nix-support/propagated-user-env-packages
+    fi
+}
+
+if test -n "$perlPreHook"; then
+    eval "$perlPreHook"
+fi
+
+genericBuild
+
+if test -n "$perlPostHook"; then
+    eval "$perlPostHook"
+fi
diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
index 20947b1dc335..bbb74058a542 100644
--- a/pkgs/development/perl-modules/generic/default.nix
+++ b/pkgs/development/perl-modules/generic/default.nix
@@ -1,6 +1,14 @@
-{ lib, stdenv, perl, buildPackages, toPerlModule }:
-
-{ nativeBuildInputs ? [], name, ... } @ attrs:
+{ lib, stdenv, perl, buildPackages, toPerlModule, makeWrapper }:
+
+{ nativeBuildInputs ? [], doUseWrapper ? false, name, ... } @ attrs:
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
@@ -33,10 +41,20 @@ toPerlModule(stdenv.mkDerivation (
   attrs
   )
   //
-  {
-    name = "perl${perl.version}-${name}";
-    builder = ./builder.sh;
-    nativeBuildInputs = nativeBuildInputs ++ [ (perl.dev or perl) ];
-    perl = buildPackages.perl;
-  }
+  (
+  if doUseWrapper then
+    {
+      name = "perl${perl.version}-${name}";
+      builder = ./builder_wrap.sh;
+      nativeBuildInputs = nativeBuildInputs ++ [ (perl.dev or perl) makeWrapper ];
+      perl = buildPackages.perl;
+    }
+  else
+    {
+      name = "perl${perl.version}-${name}";
+      builder = ./builder.sh;
+      nativeBuildInputs = nativeBuildInputs ++ [ (perl.dev or perl) ];
+      perl = buildPackages.perl;
+    }
+  )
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
