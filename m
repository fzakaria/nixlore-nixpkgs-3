From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/63] perlPackages.CHI: 0.61 -> 0.63
Date: Mon, 28 Dec 2026 03:13:16 +0000
Message-ID: <608321.patch.c57f0d196f8f@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/c57f0d196f8f95f83fe5a04a45d833b8052afbd2
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6dea281516b9..80951a096cf8 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4781,16 +4781,13 @@ with self;
 
   CHI = buildPerlPackage {
     pname = "CHI";
-    version = "0.61";
+    version = "0.63";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/A/AS/ASB/CHI-0.61.tar.gz";
-      hash = "sha256-WDVFyeUxK7QZOrFt6fVf+PS0p97RKM7o3SywIdRni1s=";
+      url = "mirror://cpan/authors/id/A/AS/ASB/CHI-0.63.tar.gz";
+      hash = "sha256-BQs+eNcyX44Y+libtgXFlZ90kFb93hhy5rO+K4P8UKQ=";
     };
-    preConfigure = ''
-      # fix error 'Unescaped left brace in regex is illegal here in regex'
-      substituteInPlace lib/CHI/t/Driver/Subcache/l1_cache.pm --replace 'qr/CHI stats: {' 'qr/CHI stats: \{'
-    '';
     buildInputs = [
+      CacheCache
       TestClass
       TestDeep
       TestException
