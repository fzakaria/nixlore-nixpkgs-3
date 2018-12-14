From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] hashcash: simplify installation
Date: Fri, 14 Dec 2018 16:13:52 +0000
Message-ID: <52075.patch.6206a783d501@nixpkgs.nixlore.dev>
In-Reply-To: <52075@nixpkgs.nixlore.dev>
References: <52075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52075/commits/6206a783d5015463de8e7bc5205bb711d00c49f6
X-GitHub-Login: kisonecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/hashcash/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/security/hashcash/default.nix b/pkgs/tools/security/hashcash/default.nix
index 521dcf87a5f3..337837f3116d 100644
--- a/pkgs/tools/security/hashcash/default.nix
+++ b/pkgs/tools/security/hashcash/default.nix
@@ -4,21 +4,18 @@ stdenv.mkDerivation rec {
   name = "hashcash-${version}";
   version = "1.22";
 
-  buildInputs = [ openssl ]; 
+  buildInputs = [ openssl ];
 
   src = fetchurl {
       url = "http://www.hashcash.org/source/hashcash-1.22.tgz";
       sha256 = "15kqaimwb2y8wvzpn73021bvay9mz1gqqfc40gk4hj6f84nz34h1";
   };
- 
+
   makeFlags = "generic-openssl LIBCRYPTO=-lcrypto";
 
   installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/man/man1  
-    install -m 0755 hashcash $out/bin
-    install -m 0755 sha1 $out/bin
-    install -m 0444 hashcash.1 $out/share/man/man1
+    install -D -m 0755 --target $out/bin hashcash sha1
+    install -D -m 0444 hashcash.1 $out/share/man/man1/hashcash.1
   '';
 
   meta = with stdenv.lib; {
