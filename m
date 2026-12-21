From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] perl: fix cross-compilation to OpenBSD
Date: Mon, 21 Dec 2026 19:35:48 +0000
Message-ID: <605667.patch.7df033216971@nixpkgs.nixlore.dev>
In-Reply-To: <605667@nixpkgs.nixlore.dev>
References: <605667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605667/commits/7df0332169712bf2df53114845a9179d7e4e2fec
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 .../interpreters/perl/interpreter.nix            | 14 ++++++++++++++
 pkgs/development/interpreters/perl/openbsd.hints | 16 ++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/interpreters/perl/openbsd.hints

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 128199bfcdfc..d4f6646b2a72 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -153,6 +153,18 @@ stdenv.mkDerivation (
               --replace "/bin/pwd" "$(type -P pwd)"
           ''
       )
+      + lib.optionalString (crossCompiling && stdenv.hostPlatform.isOpenBSD) ''
+        # https://github.com/arsv/perl-cross/pull/184
+        cp ${./openbsd.hints} cnf/hints/openbsd
+
+        # miniperl's $^O describes the build machine.
+        # https://github.com/Perl/perl5/pull/25328
+        substituteInPlace dist/Time-HiRes/Makefile.PL \
+          --replace-fail '"$^O.pl"' '"$Config{osname}.pl"'
+        # https://github.com/Perl-Toolchain-Gang/ExtUtils-MakeMaker/pull/496
+        substituteInPlace cpan/ExtUtils-MakeMaker/lib/ExtUtils/MakeMaker.pm \
+          --replace-fail '"''${^O}_$Config{osvers}"' '"$Config{osname}_$Config{osvers}"'
+      ''
       + replaceVendoredPerlDistributions
       + ''
         # Perl's build system uses the src variable, and its value may end up in
@@ -214,6 +226,8 @@ stdenv.mkDerivation (
         "-A"
         "clear:d_crypt_r"
       ]
+      # https://github.com/arsv/perl-cross/pull/184
+      ++ lib.optional (crossCompiling && stdenv.hostPlatform.isOpenBSD) "-Dosname=openbsd"
       ++ lib.optionals (crossCompiling && stdenv.hostPlatform.isMusl) [
         # musl separates mixed locale categories with semicolons.
         # https://github.com/arsv/perl-cross/pull/183
diff --git a/pkgs/development/interpreters/perl/openbsd.hints b/pkgs/development/interpreters/perl/openbsd.hints
new file mode 100644
index 000000000000..691be08d5daf
--- /dev/null
+++ b/pkgs/development/interpreters/perl/openbsd.hints
@@ -0,0 +1,16 @@
+# OpenBSD syscalls
+d_nanosleep='define'
+d_clock_gettime='define'
+d_clock_getres='define'
+d_clock_nanosleep='undef'
+d_clock='define'
+
+libswanted='m crypt pthread'
+st_ino_size=8
+
+# setlocale(LC_ALL, NULL) returns mixed locales in category order.
+d_perl_lc_all_uses_name_value_pairs='undef'
+d_perl_lc_all_category_positions_init='define'
+d_perl_lc_all_separator='define'
+perl_lc_all_separator='"/"'
+perl_lc_all_category_positions_init='{ LC_COLLATE, LC_CTYPE, LC_MONETARY, LC_NUMERIC, LC_TIME, LC_MESSAGES }'
