From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/63] perlPackages.NetSSLeay: 1.97_01 -> 2.00
Date: Mon, 28 Dec 2026 03:12:39 +0000
Message-ID: <608321.patch.b8d96584cbe3@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/b8d96584cbe3f884f2e4713789e54a38293268ef
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 525f530d499e..2b33f36bfce4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26671,20 +26671,20 @@ with self;
 
   NetSSLeay = buildPerlPackage {
     pname = "Net-SSLeay";
-    version = "1.97_01";
+    version = "2.00";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/C/CH/CHRISN/Net-SSLeay-1.97_01.tar.gz";
-      hash = "sha256-G2Rj0KW3NuzaOTMQxeS9BVCDFJNxF7f0m0yQ7PGkbN4=";
+      url = "mirror://cpan/authors/id/C/CH/CHRISN/Net-SSLeay-2.00.tar.gz";
+      hash = "sha256-YnaW91Zl2F9q0KG0a74eKuwNTmoZTZtxaMgfR334kj8=";
     };
     buildInputs = [
       pkgs.openssl
       pkgs.zlib
     ];
-    doCheck = false; # Test performs network access.
+    env.PERL_MM_USE_DEFAULT = 1; # Decline external tests.
     preConfigure = ''
       mkdir openssl
       ln -s ${lib.getLib pkgs.openssl}/lib openssl
-      ln -s ${pkgs.openssl.bin}/bin openssl
+      ln -s ${buildPackages.openssl.bin}/bin openssl
       ln -s ${pkgs.openssl.dev}/include openssl
       export OPENSSL_PREFIX=$(realpath openssl)
     '';
