From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] improve perl shebang lines by switching to `use lib ...;`
Date: Thu, 14 Feb 2019 21:28:45 +0000
Message-ID: <55786.patch.313a50d7c008@nixpkgs.nixlore.dev>
In-Reply-To: <55786@nixpkgs.nixlore.dev>
References: <55786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55786/commits/313a50d7c0087201ff18a5651c7bf52dc3426d44
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/generic/builder.sh | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/perl-modules/generic/builder.sh b/pkgs/development/perl-modules/generic/builder.sh
index b833ceb3cab0..a19c3a539743 100644
--- a/pkgs/development/perl-modules/generic/builder.sh
+++ b/pkgs/development/perl-modules/generic/builder.sh
@@ -3,30 +3,30 @@ source $stdenv/setup
 PERL5LIB="$PERL5LIB${PERL5LIB:+:}$out/lib/perl5/site_perl"
 
 perlFlags=
+perl_includes=
 for i in $(IFS=:; echo $PERL5LIB); do
     perlFlags="$perlFlags -I$i"
+    perl_includes+="${perl_includes:+, }'$i'"
 done
 
 oldPreConfigure="$preConfigure"
 preConfigure() {
-
     eval "$oldPreConfigure"
 
-    find . | while read fn; do
+    perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$perl/bin/perl\"
+}
+
+postFixup() {
+    find $out | while read fn; do
         if test -f "$fn"; then
             first=$(dd if="$fn" count=2 bs=1 2> /dev/null)
             if test "$first" = "#!"; then
                 echo "patching $fn..."
-                sed -i "$fn" -e "s|^#\!\(.*[ /]perl.*\)$|#\!\1$perlFlags|"
+                sed -i "$fn" -e "s|^#\!\(.*[ /]perl.*\)$|#\!\1\nuse lib $perl_includes;|"
             fi
         fi
     done
 
-    perl Makefile.PL PREFIX=$out INSTALLDIRS=site $makeMakerFlags PERL=$(type -P perl) FULLPERL=\"$perl/bin/perl\"
-}
-
-
-postFixup() {
     # If a user installs a Perl package, she probably also wants its
     # dependencies in the user environment (since Perl modules don't
     # have something like an RPATH, so the only way to find the
