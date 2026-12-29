From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/perl: Add a note about shifted line numbers
Date: Tue, 29 Dec 2026 15:10:55 +0000
Message-ID: <608966.patch.b180cfb070de@nixpkgs.nixlore.dev>
In-Reply-To: <608966@nixpkgs.nixlore.dev>
References: <608966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608966/commits/b180cfb070de53f6b71a57253ab912f6e5b48c4f
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229151055.s6gNQJDrf8k89ES8qdfR1vj-RuLIV0y9iCMlnlxpMvU@z>

---
 doc/languages-frameworks/perl.section.md | 15 +++++++++++++++
 doc/redirects.json                       |  3 +++
 2 files changed, 18 insertions(+)

diff --git a/doc/languages-frameworks/perl.section.md b/doc/languages-frameworks/perl.section.md
index dd95f3740837..f75e8e64c954 100644
--- a/doc/languages-frameworks/perl.section.md
+++ b/doc/languages-frameworks/perl.section.md
@@ -154,3 +154,18 @@ The output can be pasted into `pkgs/top-level/perl-packages.nix` or wherever els
 ### Cross-compiling modules {#ssec-perl-cross-compilation}
 
 Nixpkgs has experimental support for cross-compiling Perl modules. In many cases, it will just work out of the box, even for modules with native extensions. Sometimes, however, the Makefile.PL for a module may (indirectly) import a native module. In that case, you will need to make a stub for that module that will satisfy the Makefile.PL and install it into `lib/perl5/site_perl/cross_perl/${perl.version}`. See the `postInstall` for `DBI` for an example.
+
+### Shifted line numbers in tests {#ssec-perl-shifted-line-numbers}
+
+`buildPerlPackage` packages modules with a line inserted after any shebang to insert the path of dependencies. Some Perl modules perform unit tests that rely on exact line numbering which will be broken by this extra line.
+
+When encountering such a situation, the best course of action is to simply remove the offending test in the `preCheck` hook like so:
+
+```nix
+{
+  preCheck = ''
+    # Remove tests with hardcoded line numbers.
+    rm t/test-exact-line-numbers.t
+  '';
+}
+```
diff --git a/doc/redirects.json b/doc/redirects.json
index d08bbf7bac4a..18021fb27466 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1001,6 +1001,9 @@
   "ssec-cosmic-settings-fallback": [
     "index.html#ssec-cosmic-settings-fallback"
   ],
+  "ssec-perl-shifted-line-numbers": [
+    "index.html#ssec-perl-shifted-line-numbers"
+  ],
   "ssec-stdenv-dependencies": [
     "index.html#ssec-stdenv-dependencies"
   ],
