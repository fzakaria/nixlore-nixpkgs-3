From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] nftables: rely on propagated findXMLCatalogs hook
Date: Mon, 16 Oct 2017 00:43:53 +0000
Message-ID: <30457.patch.7eb12108b142@nixpkgs.nixlore.dev>
In-Reply-To: <30457@nixpkgs.nixlore.dev>
References: <30457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30457/commits/7eb12108b142b260be7c8358fcf4bf23e7cd5020
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nftables/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index c06de7ea6f2c..adc56e1a49da 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -14,9 +14,7 @@ stdenv.mkDerivation rec {
     "DB2MAN=docbook2man"
   ];
 
-  XML_CATALOG_FILES = "${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml";
-
-  nativeBuildInputs = [ pkgconfig docbook2x flex bison ];
+  nativeBuildInputs = [ pkgconfig docbook2x docbook_xml_dtd_45 flex bison ];
   buildInputs = [ libmnl libnftnl gmp readline ];
 
   meta = with stdenv.lib; {
