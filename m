From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] - asciidocs a2x uses Docbook and Dockbook XSL
Date: Mon, 16 Jul 2012 07:30:55 +0000
Message-ID: <51.patch.3aa64fbe3b37@nixpkgs.nixlore.dev>
In-Reply-To: <51@nixpkgs.nixlore.dev>
References: <51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51/commits/3aa64fbe3b37f529d51d439286dbb3f64a25b4ff
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/asciidoc/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
index a4b9d375bced..9073692d9e7c 100644
--- a/pkgs/tools/typesetting/asciidoc/default.nix
+++ b/pkgs/tools/typesetting/asciidoc/default.nix
@@ -1,4 +1,4 @@
-{ fetchurl, stdenv, python }:
+{ fetchurl, stdenv, python, libxml2, libxslt, docbook_xsl, docbook_xml_dtd_45 }:
 
 stdenv.mkDerivation rec {
   name = "asciidoc-8.6.6";
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
   preInstall = "mkdir -p $out/etc/vim";
 
   buildInputs = [ python ];
+  propagatedBuildInputs = [ libxml2 libxslt docbook_xsl docbook_xml_dtd_45]; 
 
   meta = {
     longDescription = ''
