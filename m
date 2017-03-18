From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] Add some more perl dependencies
Date: Sat, 18 Mar 2017 12:10:03 +0000
Message-ID: <24008.patch.6e0e27854f52@nixpkgs.nixlore.dev>
In-Reply-To: <24008@nixpkgs.nixlore.dev>
References: <24008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24008/commits/6e0e27854f5249b561c7d33e7f60ea48bca7a097
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/slimserver/default.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
index 7b9ea6b23f8a..85ee49fa7bc7 100644
--- a/pkgs/servers/slimserver/default.nix
+++ b/pkgs/servers/slimserver/default.nix
@@ -17,9 +17,19 @@ stdenv.mkDerivation rec {
   buildInputs = [
     makeWrapper
     perl
-    perlPackages.Log4Perl
     perlPackages.AudioScan
+    perlPackages.DBI
+    perlPackages.DigestSHA1
+    perlPackages.EV
+    perlPackages.HTMLParser
     perlPackages.ImageScale
+    # why do
+    perlPackages.JSONXS
+    perlPackages.JSONXSVersionOneAndTwo
+    perlPackages.Log4Perl
+    perlPackages.SubName
+    perlPackages.XMLParser
+    perlPackages.YAML
   ];
 
   buildPhase = ''
@@ -32,9 +42,18 @@ stdenv.mkDerivation rec {
   postFixup = ''
     wrapProgram $out/slimserver.pl \
       --set PERL5LIB "${with perlPackages; stdenv.lib.makePerlPath [
-      Log4Perl
       AudioScan
+      DBI
+      DigestSHA1
+      EV
+      HTMLParser
       ImageScale
+      JSONXS
+      JSONXSVersionOneAndTwo
+      Log4Perl
+      SubName
+      XMLParser
+      YAML
       ]}"
   '';
 
