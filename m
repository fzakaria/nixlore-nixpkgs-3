From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [wip] Rely on propagated findXMLCatalogs hook
Date: Wed, 01 May 2019 16:05:28 +0000
Message-ID: <31952.c488326387@nixpkgs.nixlore.dev>
In-Reply-To: <31952@nixpkgs.nixlore.dev>
References: <31952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31952#issuecomment-488326387
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I built all the packages successfully.

However, there is an issue that the `propagatedNativeBuildInputs` actually does not make the hook populate the environment variable.

https://github.com/NixOS/nixpkgs/blob/ef5a977a53453dceebc3879f481ea79cd1014a04/pkgs/data/sgml%2Bxml/schemas/xml-dtd/docbook/generic.nix#L7

https://github.com/NixOS/nixpkgs/blob/ef5a977a53453dceebc3879f481ea79cd1014a04/pkgs/build-support/setup-hooks/find-xml-catalogs.sh#L21

Should we change it to `propagateBuildInputs` like `docbook-xsl` does?

https://github.com/NixOS/nixpkgs/blob/ff5601a7d64a340f1e26f7e7a3e3f9a0c5ae2bbe/pkgs/data/sgml%2Bxml/stylesheets/xslt/docbook-xsl/default.nix#L15

```patch
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, pkgconfig, docbook2x, docbook_xml_dtd_45
-, flex, bison, libmnl, libnftnl, gmp, readline }:
+, flex, bison, libmnl, libnftnl, gmp, readline, findXMLCatalogs }:
 
 stdenv.mkDerivation rec {
   version = "0.9.0";
@@ -15,7 +15,11 @@
     "DB2MAN=docbook2man"
   ];
 
-  nativeBuildInputs = [ pkgconfig docbook2x docbook_xml_dtd_45 flex bison ];
+  postPatch = ''
+    echo "%%%%%%%%%%%%%%%%%%%" $XML_CATALOG_FILES
+  '';
+
+  nativeBuildInputs = [ pkgconfig docbook2x (docbook_xml_dtd_45.overrideAttrs (attrs: { propagatedBuildInputs = [findXMLCatalogs]; })) flex bison ];
   buildInputs = [ libmnl libnftnl gmp readline ];
 
   meta = with stdenv.lib; {
```
