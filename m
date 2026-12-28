From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/63] perlPackages.IOSocketSSL: 2.083 -> 2.099, add patches
Date: Mon, 28 Dec 2026 03:12:34 +0000
Message-ID: <608321.patch.87bfff4fb378@nixpkgs.nixlore.dev>
In-Reply-To: <608321@nixpkgs.nixlore.dev>
References: <608321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608321/commits/87bfff4fb37865597ad7e27c5d6e74af4b72311b
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/top-level/perl-packages.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2b33f36bfce4..5455ad00d552 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -18117,11 +18117,21 @@ with self;
 
   IOSocketSSL = buildPerlPackage {
     pname = "IO-Socket-SSL";
-    version = "2.083";
+    version = "2.099";
     src = fetchurl {
-      url = "mirror://cpan/authors/id/S/SU/SULLR/IO-Socket-SSL-2.083.tar.gz";
-      hash = "sha256-kE7yh2VECpfYqaDfWX+MPX88sKBT0bCCwQvtA7yAIGk=";
+      url = "mirror://cpan/authors/id/S/SU/SULLR/IO-Socket-SSL-2.099.tar.gz";
+      hash = "sha256-oL6AD/SFKxVn7lUA53JBetejYKv/gMAbW4dcFdRL6DI=";
     };
+    patches = [
+      (fetchpatch {
+        url = "https://github.com/noxxi/p5-io-socket-ssl/commit/6e756466cd7005bcdb2e0e18eb140f33a2355c78.patch";
+        hash = "sha256-WGBsOJSa76HJs7ZYG1px1Nv31hVfPJVf7mhE24VY/oo=";
+      })
+      (fetchpatch {
+        url = "https://github.com/noxxi/p5-io-socket-ssl/commit/6182228f8fefc4edecd0caa9e60980ff42355a47.patch";
+        hash = "sha256-OPHKIZHTT6TVnF01yb4cE7fmFX6gnUvx/0nlQjjftFU=";
+      })
+    ];
     propagatedBuildInputs = [
       MozillaCA
       NetSSLeay
@@ -18131,7 +18141,7 @@ with self;
       substituteInPlace lib/IO/Socket/SSL.pm \
         --replace "\$openssldir/cert.pem" "/etc/ssl/certs/ca-certificates.crt"
     '';
-    doCheck = false; # tries to connect to facebook.com etc.
+    env.NO_NETWORK_TESTING = 1;
     meta = {
       description = "Nearly transparent SSL encapsulation for IO::Socket::INET";
       homepage = "https://github.com/noxxi/p5-io-socket-ssl";
