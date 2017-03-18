From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] Server at least starts now
Date: Sat, 18 Mar 2017 12:10:09 +0000
Message-ID: <24008.patch.cad54958c048@nixpkgs.nixlore.dev>
In-Reply-To: <24008@nixpkgs.nixlore.dev>
References: <24008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24008/commits/cad54958c048bc67df23c4fff6ffaba9a08aff40
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/slimserver/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
index 212270b2af0d..5a3d7d3fb133 100644
--- a/pkgs/servers/slimserver/default.nix
+++ b/pkgs/servers/slimserver/default.nix
@@ -19,6 +19,7 @@ buildPerlPackage rec {
     perlPackages.AudioScan
     perlPackages.CarpClan
     perlPackages.CGI
+    perlPackages.ClassXSAccessor
     perlPackages.DataDump
     perlPackages.DataURIEncode
     perlPackages.DBDSQLite
@@ -30,6 +31,7 @@ buildPerlPackage rec {
     perlPackages.FileBOM
     perlPackages.FileCopyRecursive
     perlPackages.FileNext
+    perlPackages.FileReadBackwards
     perlPackages.FileSlurp
     perlPackages.FileWhich
     perlPackages.HTMLParser
@@ -41,6 +43,7 @@ buildPerlPackage rec {
     perlPackages.IOString
     perlPackages.JSONXSVersionOneAndTwo
     perlPackages.Log4Perl
+    perlPackages.LWPUserAgent
     perlPackages.NetHTTP
     perlPackages.ProcBackground
     perlPackages.SubName
@@ -59,6 +62,8 @@ buildPerlPackage rec {
 
 
   prePatch = ''
+    mkdir CPAN_used
+    mv CPAN/DBIx CPAN/SQL CPAN/Template* CPAN_used
     rm -rf CPAN
     rm -rf Bin
     touch Makefile.PL
@@ -68,8 +73,9 @@ buildPerlPackage rec {
 
   buildPhase = "
     mv lib tmp
-    mkdir -p lib/perl5/
-    mv tmp lib/perl5/site_perl
+    mkdir -p lib/perl5/site_perl
+    mv CPAN_used/* lib/perl5/site_perl
+    cp -rf tmp/* lib/perl5/site_perl
     mv Slim lib/perl5/site_perl
   ";
 
