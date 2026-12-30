From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gssproxy: 0.9.2 -> 0.9.3
Date: Wed, 30 Dec 2026 10:03:05 +0000
Message-ID: <609375.patch.0be9a1a89950@nixpkgs.nixlore.dev>
In-Reply-To: <609375@nixpkgs.nixlore.dev>
References: <609375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609375/commits/0be9a1a899503d88a76fc51fa561735d7cef6fea
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gssproxy/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gs/gssproxy/package.nix b/pkgs/by-name/gs/gssproxy/package.nix
index cb8cc73ab931..525a1f0c8671 100644
--- a/pkgs/by-name/gs/gssproxy/package.nix
+++ b/pkgs/by-name/gs/gssproxy/package.nix
@@ -12,13 +12,13 @@
   libxml2,
   libxslt,
   docbook-xsl-nons,
-  docbook_xml_dtd_44,
+  docbook_xml_dtd_45,
   versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gssproxy";
-  version = "0.9.2";
+  version = "0.9.3";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -26,13 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "gssapi";
     repo = "gssproxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RcT1ge/XxhTaT9hrvcHElAEAbvOtjqep3kdEw5e7WZY=";
+    hash = "sha256-QPJu2ArPoiZCinYhyUcD/6/Mi4guedx5daFSFykuDoA=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     docbook-xsl-nons
-    docbook_xml_dtd_44
+    docbook_xml_dtd_45
     libxml2
     libxslt
     pkg-config
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   makeFlags = [
-    "SGML_CATALOG_FILES=${docbook-xsl-nons}/xml/xsl/docbook/catalog.xml ${docbook_xml_dtd_44}/xml/dtd/docbook/catalog.xml"
+    "SGML_CATALOG_FILES=${docbook-xsl-nons}/xml/xsl/docbook/catalog.xml ${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml"
     "VERTO_CFLAGS=${libverto}/include"
     "VERTO_LIBS=${libverto}/lib/libverto.so"
   ];
