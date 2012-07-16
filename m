From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] - asciidoc 8.6.7
Date: Mon, 16 Jul 2012 07:30:56 +0000
Message-ID: <51.patch.cb07c90f8257@nixpkgs.nixlore.dev>
In-Reply-To: <51@nixpkgs.nixlore.dev>
References: <51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51/commits/cb07c90f8257584282e8d7c04be6549d0f5b4cc0
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/asciidoc/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/typesetting/asciidoc/default.nix b/pkgs/tools/typesetting/asciidoc/default.nix
index 9073692d9e7c..e239ad034240 100644
--- a/pkgs/tools/typesetting/asciidoc/default.nix
+++ b/pkgs/tools/typesetting/asciidoc/default.nix
@@ -1,10 +1,14 @@
-{ fetchurl, stdenv, python, libxml2, libxslt, docbook_xsl, docbook_xml_dtd_45 }:
+{ fetchhg, stdenv, python, libxml2, libxslt, docbook_xsl, docbook_xml_dtd_45 }:
 
 stdenv.mkDerivation rec {
-  name = "asciidoc-8.6.6";
-  src = fetchurl {
-    url = "mirror://sourceforge/asciidoc/${name}.tar.gz";
-    sha256 = "9d54c11716e4309ff4d942cf6a6d9745d6a28754ff1de01efed0dc659457ac71";
+  ver = "8.6.7";
+  name = "asciidoc-${ver}";
+
+  src = fetchhg {
+    name = "hg";
+    url = https://asciidoc.googlecode.com/;
+    tag = "${ver}";
+    sha256 = "1m0zd9b4qjnhpnhfcn4p3n2ffi1bl39lzh52li0fzxl3xqxqvfq2";
   };
 
   patchPhase = ''
