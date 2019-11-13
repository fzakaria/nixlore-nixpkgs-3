From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nftables: build documentation
Date: Wed, 13 Nov 2019 06:18:54 +0000
Message-ID: <73324.patch.a997b39f3508@nixpkgs.nixlore.dev>
In-Reply-To: <73324@nixpkgs.nixlore.dev>
References: <73324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73324/commits/a997b39f35083d8dd215bb24aa54bf4df3456b30
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nftables/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index 9b4f2f1c544a..de3e3f6b37e9 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -1,4 +1,5 @@
 { stdenv, fetchurl, pkgconfig, bison, flex
+, asciidoc, libxslt, findXMLCatalogs, docbook_xml_dtd_45, docbook_xsl
 , libmnl, libnftnl, libpcap
 , gmp, jansson, readline
 , withXtables ? false , iptables
@@ -16,11 +17,13 @@ stdenv.mkDerivation rec {
   };
 
   configureFlags = [
-    "--disable-man-doc"
     "--with-json"
   ] ++ optional withXtables "--with-xtables";
 
-  nativeBuildInputs = [ pkgconfig bison flex ];
+  nativeBuildInputs = [
+    pkgconfig bison flex
+    asciidoc libxslt findXMLCatalogs docbook_xml_dtd_45 docbook_xsl
+  ];
 
   buildInputs = [
     libmnl libnftnl libpcap
