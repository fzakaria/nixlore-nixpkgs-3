From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Finance::Quote 1.19
Date: Sun, 16 Feb 2014 13:36:08 +0000
Message-ID: <1759.patch.d1cf12a57350@nixpkgs.nixlore.dev>
In-Reply-To: <1759@nixpkgs.nixlore.dev>
References: <1759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1759/commits/d1cf12a573505223df23a3089384d09f0e07c46d
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This restores access to Yahoo. It is not available on CPAN yet, so the
download refers to Sourceforge directly.
---
 .../perl-modules/finance-quote-yahoo.patch           | 12 ------------
 pkgs/top-level/perl-packages.nix                     |  9 ++++-----
 2 files changed, 4 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/development/perl-modules/finance-quote-yahoo.patch

diff --git a/pkgs/development/perl-modules/finance-quote-yahoo.patch b/pkgs/development/perl-modules/finance-quote-yahoo.patch
deleted file mode 100644
index 213d96c31c84..000000000000
--- a/pkgs/development/perl-modules/finance-quote-yahoo.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -ru Finance-Quote-1.18-orig/lib/Finance/Quote/Yahoo/USA.pm Finance-Quote-1.18/lib/Finance/Quote/Yahoo/USA.pm
---- Finance-Quote-1.18-orig/lib/Finance/Quote/Yahoo/USA.pm	2012-09-30 13:37:20.000000000 +0000
-+++ Finance-Quote-1.18/lib/Finance/Quote/Yahoo/USA.pm	2014-02-13 22:02:53.538698928 +0000
-@@ -41,7 +41,7 @@
- 
- # URLs of where to obtain information.
- 
--$YAHOO_URL = ("http://finance.yahoo.com/d");
-+$YAHOO_URL = ("http://finance.yahoo.com/d/quotes.csv");
- 
- sub methods {return (canada   => \&yahoo,
-                      usa      => \&yahoo,
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index a42af7720460..55243cb7371c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3552,13 +3552,12 @@ let self = _self // overrides; _self = with self; {
   };
 
   FinanceQuote = buildPerlPackage {
-    name = "Finance-Quote-1.18";
+    name = "Finance-Quote-1.19";
     src = fetchurl {
-      url = mirror://cpan/authors/id/E/EC/ECOCODE/Finance-Quote-1.18.tar.gz;
-      sha256 = "4240faabe0646defd4ec76ca9e111977b9e8060eaec41adeb284eb422a428393";
+      url = mirror://sourceforge/finance-quote/1.19/Finance-Quote-1.19.tar.gz;
+      sha256 = "0z1dqxw4by7rkwm113qp2mlhl5r0znr22kzinvr1p82svn0zvm2d";
     };
-    propagatedBuildInputs = [ CryptSSLeay HTMLTableExtract HTMLTree HTTPMessage LWP ];
-    patches = [ ../development/perl-modules/finance-quote-yahoo.patch ];
+    propagatedBuildInputs = [ CryptSSLeay HTMLTableExtract HTMLTree HTTPMessage LWP DateCalc JSON ];
     meta = {
       homepage = http://finance-quote.sourceforge.net/;
       description = "Get stock and mutual fund quotes from various exchanges";
