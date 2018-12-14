From: "Jim Fowler" <fowler@math.osu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] more idiomatic nix
Date: Fri, 14 Dec 2018 16:13:53 +0000
Message-ID: <52075.patch.6b8c09bffca8@nixpkgs.nixlore.dev>
In-Reply-To: <52075@nixpkgs.nixlore.dev>
References: <52075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52075/commits/6b8c09bffca82c1373c38586cac2032088f0e5bf
X-GitHub-Login: kisonecat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/hashcash/default.nix | 26 ++++++++++++++----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/security/hashcash/default.nix b/pkgs/tools/security/hashcash/default.nix
index 337837f3116d..a28822ecd951 100644
--- a/pkgs/tools/security/hashcash/default.nix
+++ b/pkgs/tools/security/hashcash/default.nix
@@ -1,23 +1,27 @@
 { stdenv, fetchurl, openssl }:
 
 stdenv.mkDerivation rec {
-  name = "hashcash-${version}";
+  pname = "hashcash";
   version = "1.22";
-
+  
   buildInputs = [ openssl ];
 
   src = fetchurl {
-      url = "http://www.hashcash.org/source/hashcash-1.22.tgz";
-      sha256 = "15kqaimwb2y8wvzpn73021bvay9mz1gqqfc40gk4hj6f84nz34h1";
+    url = "http://www.hashcash.org/source/hashcash-${version}.tgz";
+    sha256 = "15kqaimwb2y8wvzpn73021bvay9mz1gqqfc40gk4hj6f84nz34h1";
   };
+  
+  makeFlags = [
+    "generic-openssl"
+    "LIBCRYPTO=-lcrypto"
+  ];
 
-  makeFlags = "generic-openssl LIBCRYPTO=-lcrypto";
-
-  installPhase = ''
-    install -D -m 0755 --target $out/bin hashcash sha1
-    install -D -m 0444 hashcash.1 $out/share/man/man1/hashcash.1
-  '';
-
+  installFlags = [
+    "INSTALL_PATH=${placeholder "out"}/bin"
+    "MAN_INSTALL_PATH=${placeholder "out"}/share/man/man1"
+    "DOC_INSTALL_PATH=${placeholder "out"}/share/doc/hashcash-$(version)"
+  ];
+  
   meta = with stdenv.lib; {
     description = "Proof-of-work algorithm used as spam and denial-of-service counter measure";
     homepage = http://hashcash.org;
