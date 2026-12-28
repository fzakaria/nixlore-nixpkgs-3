From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/63] perlPackages.MailDMARC: 1.20230215 -> 2.20261227
Date: Mon, 28 Dec 2026 03:13:31 +0000
Message-ID: <608321.patch.57c85139f115@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/57c85139f115f6422c192f8b3010d7e4ee993e3f
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 56a5ed1c49fb..3c9420e7a452 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20678,22 +20678,19 @@ with self;
 
   MailDMARC = buildPerlPackage {
     pname = "Mail-DMARC";
-    version = "1.20230215";
+    version = "2.20261227";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/M/MB/MBRADSHAW/Mail-DMARC-1.20230215.tar.gz";
-      hash = "sha256-V9z1R1nLkkSOVukUE0D2E0QnTFjZ3WWqkKqczw5+uQM=";
+      url = "mirror://cpan/authors/id/M/MS/MSIMERSON/Mail-DMARC-2.20261227.tar.gz";
+      hash = "sha256-p7X5+sTpC9x/LOvq1S0bX0lbE41pc/bdGcIlqF1oqRM=";
     };
     buildInputs = [
       ExtUtilsMakeMaker
       FileShareDirInstall
     ];
-    doCheck = false; # uses actual DNS at runtime
     checkInputs = [
-      XMLSAX
-      XMLValidatorSchema
+      NetDNSResolverMock
       TestException
       TestFileShareDir
-      TestMore
       TestOutput
     ];
     propagatedBuildInputs = [
@@ -20702,6 +20699,7 @@ with self;
       DBIxSimple
       EmailMIME
       EmailSender
+      EmailSimple
       Encode
       FileShareDir
       GetoptLong
