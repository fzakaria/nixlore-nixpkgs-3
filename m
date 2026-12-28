From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/63] perlPackages.{SerealDecoder,SerealEncoder,Sereal}: 5.006 -> 5.012
Date: Mon, 28 Dec 2026 03:13:18 +0000
Message-ID: <608321.patch.bc3229236912@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/bc32292369128662017d2a8b0b26c9060f9e8b31
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031318.cWjg3UF3sSZyJeUxj1gQPxaPLbgWeKH0nNx2MBCttT0@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 7fb239e26248..3adee4eecbe1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -30878,10 +30878,10 @@ with self;
 
   SerealDecoder = buildPerlPackage {
     pname = "Sereal-Decoder";
-    version = "5.006";
+    version = "5.012";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Y/YV/YVES/Sereal-Decoder-5.006.tar.gz";
-      hash = "sha256-eZGFXpGBo3nJsBIv6PwvaONEnJFhaow1eSbxFh9oR2g=";
+      url = "mirror://cpan/authors/id/Y/YV/YVES/Sereal-Decoder-5.012.tar.gz";
+      hash = "sha256-ZvKBOvCSqQ/PjFvwHbyLHwB8Gx+UPLTvANGEF6KWpxk=";
     };
     buildInputs = [
       TestDeep
@@ -30889,7 +30889,7 @@ with self;
       TestLongString
       TestWarn
     ];
-    preBuild = "ls";
+    makeFlags = [ "AR=${stdenv.cc.targetPrefix}ar" ];
     meta = {
       description = "Fast, compact, powerful binary deserialization";
       homepage = "https://github.com/Sereal/Sereal";
@@ -30903,18 +30903,19 @@ with self;
 
   SerealEncoder = buildPerlPackage {
     pname = "Sereal-Encoder";
-    version = "5.006";
+    version = "5.012";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Y/YV/YVES/Sereal-Encoder-5.006.tar.gz";
-      hash = "sha256-kLQsyHdZgq4MdJno9ZLOeu+ug0M1g+EKWtVxKBHRcK0=";
+      url = "mirror://cpan/authors/id/Y/YV/YVES/Sereal-Encoder-5.012.tar.gz";
+      hash = "sha256-UEIui5SgCyCsVY6jrSWU/nn6doGUtf43EM5UHYNBr7k=";
     };
     buildInputs = [
-      SerealDecoder
       TestDeep
       TestDifferences
       TestLongString
       TestWarn
     ];
+    propagatedBuildInputs = [ SerealDecoder ];
+    makeFlags = [ "AR=${stdenv.cc.targetPrefix}ar" ];
     meta = {
       description = "Fast, compact, powerful binary serialization";
       homepage = "https://github.com/Sereal/Sereal";
@@ -30928,13 +30929,14 @@ with self;
 
   Sereal = buildPerlPackage {
     pname = "Sereal";
-    version = "5.006";
+    version = "5.012";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/Y/YV/YVES/Sereal-5.006.tar.gz";
-      hash = "sha256-uwXnY+1ry+pEx5IX/vCy05GKwVRxlHIwOMbER+5vWd4=";
+      url = "mirror://cpan/authors/id/Y/YV/YVES/Sereal-5.012.tar.gz";
+      hash = "sha256-E7AS1oB7Y3llQFADcJb5/EmzES3x1fzg3ydHTh/0TVU=";
     };
     buildInputs = [
       TestDeep
+      TestDifferences
       TestLongString
       TestWarn
     ];
