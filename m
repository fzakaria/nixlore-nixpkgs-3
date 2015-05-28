From: "Daniel Fox Franke" <dfoxfranke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] cvs-fast-export: don't link against librt
Date: Thu, 28 May 2015 18:02:23 +0000
Message-ID: <8043.patch.42d3daeb2cbb@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043/commits/42d3daeb2cbb425a35e9efe382a0c1cdf51b04bc
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's superfluous on Linux, and it breaks the build on Darwin.

(cherry picked from commit 07903b161715f2017ce9fed8c434db4524f7edc9)
---
 pkgs/applications/version-management/cvs-fast-export/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/cvs-fast-export/default.nix b/pkgs/applications/version-management/cvs-fast-export/default.nix
index 15035a345d4e..62a58ee985c0 100644
--- a/pkgs/applications/version-management/cvs-fast-export/default.nix
+++ b/pkgs/applications/version-management/cvs-fast-export/default.nix
@@ -30,6 +30,7 @@ mkDerivation rec {
   preBuild = ''
     makeFlagsArray=(
       XML_CATALOG_FILES="${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xml_xslt}/xml/xsl/docbook/catalog.xml"
+      LIBS=""
       prefix="$out"
     )
   '';
