From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] libqrtr-glib: enable structuredAttrs, modernize
Date: Sat, 12 Dec 2026 15:19:23 +0000
Message-ID: <601400.patch.e6d087698989@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/e6d0876989897ade53ebf1f589cf71781feb1d88
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151923.JIpmaL-CLjUwkXqaTXi4v7RQxoua4pdh9uYkn8qE2DM@z>

---
 pkgs/by-name/li/libqrtr-glib/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libqrtr-glib/package.nix b/pkgs/by-name/li/libqrtr-glib/package.nix
index d8983e84ac37..27d72e835dfc 100644
--- a/pkgs/by-name/li/libqrtr-glib/package.nix
+++ b/pkgs/by-name/li/libqrtr-glib/package.nix
@@ -11,6 +11,7 @@
   docbook-xsl-nons,
   docbook_xml_dtd_43,
   glib,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.freedesktop.org";
     owner = "mobile-broadband";
     repo = "libqrtr-glib";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-1zsGwZogsI0QvIvvQy5FhcRSq2Q75/J724OcM+K/QBo=";
   };
 
@@ -53,11 +54,16 @@ stdenv.mkDerivation (finalAttrs: {
     glib
   ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://gitlab.freedesktop.org/mobile-broadband/libqrtr-glib";
     description = "Qualcomm IPC Router protocol helper library";
     teams = [ lib.teams.freedesktop ];
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl2Plus;
+    pkgConfigModules = [ "qrtr-glib" ];
   };
 })
