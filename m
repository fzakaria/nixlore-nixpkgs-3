From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nftables: rely on propagated findXMLCatalogs hook
Date: Wed, 22 Nov 2017 22:23:06 +0000
Message-ID: <31952.patch.66b8bc32948b@nixpkgs.nixlore.dev>
In-Reply-To: <31952@nixpkgs.nixlore.dev>
References: <31952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31952/commits/66b8bc32948bd8eb37f159db493591c50e1d7fb2
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nftables/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
index b4878ff4eac1..216cf87bed13 100644
--- a/pkgs/os-specific/linux/nftables/default.nix
+++ b/pkgs/os-specific/linux/nftables/default.nix
@@ -15,9 +15,7 @@ stdenv.mkDerivation rec {
     "DB2MAN=docbook2man"
   ];
 
-  XML_CATALOG_FILES = "${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml";
-
-  nativeBuildInputs = [ pkgconfig docbook2x flex bison ];
+  nativeBuildInputs = [ pkgconfig docbook2x docbook_xml_dtd_45 flex bison ];
   buildInputs = [ libmnl libnftnl gmp readline ];
 
   meta = with stdenv.lib; {
