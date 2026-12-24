From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] docbook-xsl-nons: hardcode suffix and legacySuffix in catalog patch
Date: Thu, 24 Dec 2026 15:35:57 +0000
Message-ID: <606956.patch.b00bf78013ac@nixpkgs.nixlore.dev>
In-Reply-To: <606956@nixpkgs.nixlore.dev>
References: <606956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606956/commits/b00bf78013ac51c1623a5789ad272fd9362fc371
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the unused `suffix` and `legacySuffix` let-bindings and inline their values directly into `catalog-legacy-uris.patch`.
---
 .../do/docbook-xsl-nons/catalog-legacy-uris.patch      | 10 +++++-----
 pkgs/by-name/do/docbook-xsl-nons/package.nix           |  5 -----
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/do/docbook-xsl-nons/catalog-legacy-uris.patch b/pkgs/by-name/do/docbook-xsl-nons/catalog-legacy-uris.patch
index 72922eee96c4..7e7676aa12f0 100644
--- a/pkgs/by-name/do/docbook-xsl-nons/catalog-legacy-uris.patch
+++ b/pkgs/by-name/do/docbook-xsl-nons/catalog-legacy-uris.patch
@@ -1,10 +1,10 @@
 --- a/catalog.xml
 +++ b/catalog.xml
 @@ -5,4 +5,7 @@
-   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl@suffix@/current/" rewritePrefix="./"/>
-   <rewriteURI uriStartString="http://cdn.docbook.org/release/xsl@suffix@/@version@/" rewritePrefix="./"/>
-   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl@suffix@/@version@/" rewritePrefix="./"/>
+   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl-nons/current/" rewritePrefix="./"/>
+   <rewriteURI uriStartString="http://cdn.docbook.org/release/xsl-nons/@version@/" rewritePrefix="./"/>
+   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl-nons/@version@/" rewritePrefix="./"/>
 +  <!-- legacy URIs -->
-+  <rewriteURI uriStartString="http://docbook.sourceforge.net/release/xsl@legacySuffix@/current/" rewritePrefix="./"/>
-+  <rewriteSystem systemIdStartString="http://docbook.sourceforge.net/release/xsl@legacySuffix@/current/" rewritePrefix="./"/>
++  <rewriteURI uriStartString="http://docbook.sourceforge.net/release/xsl/current/" rewritePrefix="./"/>
++  <rewriteSystem systemIdStartString="http://docbook.sourceforge.net/release/xsl/current/" rewritePrefix="./"/>
  </catalog>
diff --git a/pkgs/by-name/do/docbook-xsl-nons/package.nix b/pkgs/by-name/do/docbook-xsl-nons/package.nix
index 43d01888f70f..2eb013a77233 100644
--- a/pkgs/by-name/do/docbook-xsl-nons/package.nix
+++ b/pkgs/by-name/do/docbook-xsl-nons/package.nix
@@ -11,10 +11,6 @@
   withManOptDedupPatch ? false,
 }:
 
-let
-  suffix = "-nons";
-  legacySuffix = "";
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "docbook-xsl-nons";
   version = "1.79.2";
@@ -44,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Add legacy sourceforge.net URIs to the catalog
     (replaceVars ./catalog-legacy-uris.patch {
-      inherit legacySuffix suffix;
       inherit (finalAttrs) version;
     })
   ]
