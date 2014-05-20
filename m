From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkpasswd: update to 5.1.2 and fix url
Date: Tue, 20 May 2014 10:19:29 +0000
Message-ID: <2702.patch.d1a387e0ea60@nixpkgs.nixlore.dev>
In-Reply-To: <2702@nixpkgs.nixlore.dev>
References: <2702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2702/commits/d1a387e0ea60aa61605d2f9f4192ddc3809e6e61
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/mkpasswd/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/mkpasswd/default.nix b/pkgs/tools/security/mkpasswd/default.nix
index 624fcdbe6c6a..b18ef0d1d54b 100644
--- a/pkgs/tools/security/mkpasswd/default.nix
+++ b/pkgs/tools/security/mkpasswd/default.nix
@@ -1,16 +1,18 @@
-{ stdenv, fetchurl
+{ stdenv, fetchurl, perl
 }:
   
 stdenv.mkDerivation rec {
   name = "mkpasswd-${version}";
 
-  version = "5.1.1";
+  version = "5.1.2";
 
   src = fetchurl {
     url = "http://ftp.debian.org/debian/pool/main/w/whois/whois_${version}.tar.xz";
-    sha256 = "0i06a9mb9qcq272782mg6dffv3k7bqkw4cdr31yrc0s6jqylryv9";
+    sha256 = "00sl19b1p8l3gvdrx8lwvib0pcpfw8v0n8crw9lsabvp1s8pc7q2";
   };
 
+  buildInputs = [ perl ];
+
   preConfigure = ''
     substituteInPlace Makefile --replace "prefix = /usr" "prefix = $out"
   '';
