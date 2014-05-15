From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkpasswd: Update to 5.1.2
Date: Thu, 15 May 2014 08:25:53 +0000
Message-ID: <2653.patch.a8669a5a28f8@nixpkgs.nixlore.dev>
In-Reply-To: <2653@nixpkgs.nixlore.dev>
References: <2653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2653/commits/a8669a5a28f81a221907956914fb13763df34e42
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/mkpasswd/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/mkpasswd/default.nix b/pkgs/tools/security/mkpasswd/default.nix
index 624fcdbe6c6a..4ab649ee1b96 100644
--- a/pkgs/tools/security/mkpasswd/default.nix
+++ b/pkgs/tools/security/mkpasswd/default.nix
@@ -1,16 +1,18 @@
-{ stdenv, fetchurl
+{ stdenv, fetchurl, perl
 }:
-  
+
 stdenv.mkDerivation rec {
   name = "mkpasswd-${version}";
 
-  version = "5.1.1";
+  version = "5.1.2";
 
   src = fetchurl {
     url = "http://ftp.debian.org/debian/pool/main/w/whois/whois_${version}.tar.xz";
-    sha256 = "0i06a9mb9qcq272782mg6dffv3k7bqkw4cdr31yrc0s6jqylryv9";
+    sha256 = "021f76910e772fa569e299210b36e2eeb20b56dc9ca29edb7e83a21b560a5403";
   };
 
+  buildInputs = [ perl ];
+
   preConfigure = ''
     substituteInPlace Makefile --replace "prefix = /usr" "prefix = $out"
   '';
