From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] docbook-xsl-ns: hardcode suffix and legacySuffix in catalog patch
Date: Thu, 24 Dec 2026 15:35:58 +0000
Message-ID: <606956.patch.b0f128dfdc74@nixpkgs.nixlore.dev>
In-Reply-To: <606956@nixpkgs.nixlore.dev>
References: <606956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606956/commits/b0f128dfdc74c91d7df6b64558e0511b60f28367
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the unused `suffix` and `legacySuffix` let-bindings and inline their values directly into `catalog-legacy-uris.patch`.
---
 .../do/docbook-xsl-ns/catalog-legacy-uris.patch        | 10 +++++-----
 pkgs/by-name/do/docbook-xsl-ns/package.nix             |  5 -----
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/do/docbook-xsl-ns/catalog-legacy-uris.patch b/pkgs/by-name/do/docbook-xsl-ns/catalog-legacy-uris.patch
index 72922eee96c4..34063b4af982 100644
--- a/pkgs/by-name/do/docbook-xsl-ns/catalog-legacy-uris.patch
+++ b/pkgs/by-name/do/docbook-xsl-ns/catalog-legacy-uris.patch
@@ -1,10 +1,10 @@
 --- a/catalog.xml
 +++ b/catalog.xml
 @@ -5,4 +5,7 @@
-   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl@suffix@/current/" rewritePrefix="./"/>
-   <rewriteURI uriStartString="http://cdn.docbook.org/release/xsl@suffix@/@version@/" rewritePrefix="./"/>
-   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl@suffix@/@version@/" rewritePrefix="./"/>
+   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl/current/" rewritePrefix="./"/>
+   <rewriteURI uriStartString="http://cdn.docbook.org/release/xsl/@version@/" rewritePrefix="./"/>
+   <rewriteSystem systemIdStartString="http://cdn.docbook.org/release/xsl/@version@/" rewritePrefix="./"/>
 +  <!-- legacy URIs -->
-+  <rewriteURI uriStartString="http://docbook.sourceforge.net/release/xsl@legacySuffix@/current/" rewritePrefix="./"/>
-+  <rewriteSystem systemIdStartString="http://docbook.sourceforge.net/release/xsl@legacySuffix@/current/" rewritePrefix="./"/>
++  <rewriteURI uriStartString="http://docbook.sourceforge.net/release/xsl-ns/current/" rewritePrefix="./"/>
++  <rewriteSystem systemIdStartString="http://docbook.sourceforge.net/release/xsl-ns/current/" rewritePrefix="./"/>
  </catalog>
diff --git a/pkgs/by-name/do/docbook-xsl-ns/package.nix b/pkgs/by-name/do/docbook-xsl-ns/package.nix
index d5beccea6ec0..a6323f6ac490 100644
--- a/pkgs/by-name/do/docbook-xsl-ns/package.nix
+++ b/pkgs/by-name/do/docbook-xsl-ns/package.nix
@@ -11,10 +11,6 @@
   withManOptDedupPatch ? false,
 }:
 
-let
-  suffix = "";
-  legacySuffix = "-ns";
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "docbook-xsl-ns";
   version = "1.79.2";
@@ -44,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Add legacy sourceforge.net URIs to the catalog
     (replaceVars ./catalog-legacy-uris.patch {
-      inherit legacySuffix suffix;
       inherit (finalAttrs) version;
     })
   ]
