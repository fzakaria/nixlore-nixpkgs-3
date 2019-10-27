From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] perl-modules: fix building
Date: Sun, 27 Oct 2019 10:48:43 +0000
Message-ID: <72074.patch.cbfdbbfdf84c@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/cbfdbbfdf84cc614d20b1cbd5026e2ff8973a867
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../perl-modules/generic/default.nix          | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
index 79c7919a3541..d19ed42e2204 100644
--- a/pkgs/development/perl-modules/generic/default.nix
+++ b/pkgs/development/perl-modules/generic/default.nix
@@ -19,17 +19,19 @@ toPerlModule(stdenv.mkDerivation (
 
     checkTarget = "test";
 
-    # Prevent CPAN downloads.
-    PERL_AUTOINSTALL = "--skipdeps";
-
-    # From http://wiki.cpantesters.org/wiki/CPANAuthorNotes: "allows
-    # authors to skip certain tests (or include certain tests) when
-    # the results are not being monitored by a human being."
-    AUTOMATED_TESTING = true;
-
-    # current directory (".") is removed from @INC in Perl 5.26 but many old libs rely on it
-    # https://metacpan.org/pod/release/XSAWYERX/perl-5.26.0/pod/perldelta.pod#Removal-of-the-current-directory-%28%22.%22%29-from-@INC
-    PERL_USE_UNSAFE_INC = "1";
+    env = {
+      # Prevent CPAN downloads.
+      PERL_AUTOINSTALL = "--skipdeps";
+
+      # From http://wiki.cpantesters.org/wiki/CPANAuthorNotes: "allows
+      # authors to skip certain tests (or include certain tests) when
+      # the results are not being monitored by a human being."
+      AUTOMATED_TESTING = true;
+
+      # current directory (".") is removed from @INC in Perl 5.26 but many old libs rely on it
+      # https://metacpan.org/pod/release/XSAWYERX/perl-5.26.0/pod/perldelta.pod#Removal-of-the-current-directory-%28%22.%22%29-from-@INC
+      PERL_USE_UNSAFE_INC = "1";
+    };
 
     meta.homepage = "https://metacpan.org/release/${lib.getName attrs}"; # TODO: phase-out `attrs.name`
     meta.platforms = perl.meta.platforms;
