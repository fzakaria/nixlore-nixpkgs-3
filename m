From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/63] perlPackages.YAMLPP: 0.38.0 -> 0.43.0
Date: Mon, 28 Dec 2026 03:13:19 +0000
Message-ID: <608321.patch.f6134fcb8749@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/f6134fcb87492a4a2c32596e847905ed67510674
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228031319.6RCCrxYDnfR2VMrRjE0mv9hfDuH8oG6Iupek8C5W2lg@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 3adee4eecbe1..46a820daf3ba 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -39802,15 +39802,12 @@ with self;
 
   YAMLPP = buildPerlPackage {
     pname = "YAML-PP";
-    version = "0.38.0";
+    version = "0.43.0";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/T/TI/TINITA/YAML-PP-v0.38.0.tar.gz";
-      hash = "sha256-qBlGXFL2o0EEmjlCdCwI4E8olLKmZILkOn9AfOELTqA=";
+      url = "mirror://cpan/authors/id/T/TI/TINITA/YAML-PP-v0.43.0.tar.gz";
+      hash = "sha256-9KKm0isyox5BjevL0EuEO6CZf53qD8wflrCLLy68suc=";
     };
-    buildInputs = [
-      TestDeep
-      TestWarn
-    ];
+    buildInputs = [ TestWarnings ];
     meta = {
       description = "YAML 1.2 Processor";
       license = with lib.licenses; [
