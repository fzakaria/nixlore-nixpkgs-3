From: "Daniel Fox Franke" <dfoxfranke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cvs-fast-export: patch shebangs in source tree
Date: Wed, 26 Aug 2015 02:08:35 +0000
Message-ID: <9447.patch.0912bdfa925e@nixpkgs.nixlore.dev>
In-Reply-To: <9447@nixpkgs.nixlore.dev>
References: <9447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9447/commits/0912bdfa925e423106f487dcda0afa5673bb0c59
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows unit tests to run successfully in chroot build
environments, which lack /usr/bin/env.
---
 .../applications/version-management/cvs-fast-export/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/version-management/cvs-fast-export/default.nix b/pkgs/applications/version-management/cvs-fast-export/default.nix
index cf80dd3ef67f..15035a345d4e 100644
--- a/pkgs/applications/version-management/cvs-fast-export/default.nix
+++ b/pkgs/applications/version-management/cvs-fast-export/default.nix
@@ -25,6 +25,8 @@ mkDerivation rec {
     python27 rcs cvs git makeWrapper
   ];
 
+  postPatch = "patchShebangs .";
+
   preBuild = ''
     makeFlagsArray=(
       XML_CATALOG_FILES="${docbook_xml_dtd_45}/xml/dtd/docbook/catalog.xml ${docbook_xml_xslt}/xml/xsl/docbook/catalog.xml"
