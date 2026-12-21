From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] perl: fix cross-compilation to FreeBSD, NetBSD and OpenBSD
Date: Mon, 21 Dec 2026 19:35:49 +0000
Message-ID: <605667.patch.2deabc9e8a2e@nixpkgs.nixlore.dev>
In-Reply-To: <605667@nixpkgs.nixlore.dev>
References: <605667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605667/commits/2deabc9e8a2e54f11a25e2d2ad4ff066bf4e0091
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/development/interpreters/perl/bsd.hints       | 14 ++++++++++++++
 pkgs/development/interpreters/perl/interpreter.nix | 12 ++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/interpreters/perl/bsd.hints

diff --git a/pkgs/development/interpreters/perl/bsd.hints b/pkgs/development/interpreters/perl/bsd.hints
new file mode 100644
index 000000000000..77f3cf629f12
--- /dev/null
+++ b/pkgs/development/interpreters/perl/bsd.hints
@@ -0,0 +1,14 @@
+d_nanosleep='define'
+d_clock_gettime='define'
+d_clock_getres='define'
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
diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index d34553995149..9fe7ddcc159f 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -33,6 +33,9 @@ assert (enableCrypt -> (libxcrypt != null));
 
 let
   crossCompiling = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
+  crossBSD =
+    crossCompiling
+    && (stdenv.hostPlatform.isFreeBSD || stdenv.hostPlatform.isNetBSD || stdenv.hostPlatform.isOpenBSD);
   commonPatches = [
     # Do not look in /usr etc. for dependencies.
     ./no-sys-dirs.patch
@@ -153,6 +156,10 @@ stdenv.mkDerivation (
               --replace "/bin/pwd" "$(type -P pwd)"
           ''
       )
+      + lib.optionalString crossBSD ''
+        # https://github.com/arsv/perl-cross/pull/184
+        cp ${./bsd.hints} cnf/hints/${stdenv.hostPlatform.parsed.kernel.name}
+      ''
       + replaceVendoredPerlDistributions
       + ''
         # Perl's build system uses the src variable, and its value may end up in
@@ -214,6 +221,11 @@ stdenv.mkDerivation (
         "-A"
         "clear:d_crypt_r"
       ]
+      # https://github.com/arsv/perl-cross/pull/184
+      ++ lib.optionals crossBSD [
+        "-Dosname=${stdenv.hostPlatform.parsed.kernel.name}"
+        "-Dd_clock_nanosleep=${if stdenv.hostPlatform.isOpenBSD then "undef" else "define"}"
+      ]
       ++ lib.optionals (crossCompiling && stdenv.hostPlatform.isMusl) [
         # musl separates mixed locale categories with semicolons.
         # https://github.com/arsv/perl-cross/pull/183
