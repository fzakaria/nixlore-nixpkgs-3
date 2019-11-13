From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: build documentation
Date: Wed, 13 Nov 2019 08:21:15 +0000
Message-ID: <73324.c553291260@nixpkgs.nixlore.dev>
In-Reply-To: <73324@nixpkgs.nixlore.dev>
References: <73324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73324#issuecomment-553291260
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check this variant
```
diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index de3e3f6b37e..052a8dd3b5a 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -1,8 +1,9 @@
-{ stdenv, fetchurl, pkgconfig, bison, flex
+{ stdenv, fetchurl, pkgconfig, bison, flex, file
 , asciidoc, libxslt, findXMLCatalogs, docbook_xml_dtd_45, docbook_xsl
 , libmnl, libnftnl, libpcap
 , gmp, jansson, readline
 , withXtables ? false , iptables
+, withDebugSymbols ? false
 }:

 with stdenv.lib;
@@ -16,12 +17,8 @@ stdenv.mkDerivation rec {
     sha256 = "1x8kalbggjq44j4916i6vyv1rb20dlh1dcsf9xvzqsry2j063djw";
   };

-  configureFlags = [
-    "--with-json"
-  ] ++ optional withXtables "--with-xtables";
-
   nativeBuildInputs = [
-    pkgconfig bison flex
+    pkgconfig bison flex file
     asciidoc libxslt findXMLCatalogs docbook_xml_dtd_45 docbook_xsl
   ];

@@ -30,6 +27,16 @@ stdenv.mkDerivation rec {
     gmp readline jansson
   ] ++ optional withXtables iptables;

+  preConfigure = ''
+    substituteInPlace ./configure --replace /usr/bin/file ${file}/bin/file
+  '';
+
+  configureFlags = [
+    "--with-json"
+    "--with-mini-gmp"
+  ] ++ optional withXtables "--with-xtables"
+    ++ optional (!withDebugSymbols) "--disable-debug";
+
   meta = {
     description = "The project that aims to replace the existing {ip,ip6,arp,eb}tables framework";
     homepage = "https://netfilter.org/projects/nftables/";
```
Fixed this error
`./configure: line 7055: /usr/bin/file: No such file or directory`

Need create new PR?
