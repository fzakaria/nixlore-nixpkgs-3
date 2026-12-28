From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/63] perlPackages.MailSPF: 2.9.0 -> 3.20261105
Date: Mon, 28 Dec 2026 03:13:17 +0000
Message-ID: <608321.patch.baba0615d088@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/baba0615d0885f148a8dde97f970d3504cf81e0d
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e140f0b989ab..56a5ed1c49fb 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -20940,27 +20940,18 @@ with self;
 
   MailSPF = buildPerlPackage {
     pname = "Mail-SPF";
-    version = "2.9.0";
+    version = "3.20261105";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/J/JM/JMEHNLE/mail-spf/Mail-SPF-v2.9.0.tar.gz";
-      hash = "sha256-YctZFfHHrMepMf/Bv8EpG9+sVV4qRusjkbmV6p7LYWI=";
+      url = "mirror://cpan/authors/id/M/MB/MBRADSHAW/Mail-SPF-3.20261105.tar.gz";
+      hash = "sha256-X3vBHT+GbXVa+uXst5rHex7AvipKI1cXW+KpE13P5v0=";
     };
-    # remove this patch patches = [ ../development/perl-modules/Mail-SPF.patch ];
-
-    buildInputs = [
-      ModuleBuild
-      NetDNSResolverProgrammable
-    ];
+    buildInputs = [ NetDNSResolverProgrammable ];
     propagatedBuildInputs = [
       Error
       NetAddrIP
       NetDNS
       URI
     ];
-
-    buildPhase = "perl Build.PL --install_base=$out --install_path=\"sbin=$out/bin\" --install_path=\"lib=$out/${perl.libPrefix}\"; ./Build build ";
-
-    doCheck = false; # The main test performs network access
     meta = {
       description = "Object-oriented implementation of Sender Policy Framework";
       license = lib.licenses.bsd3;
