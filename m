From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] colordiff: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:34:36 +0000
Message-ID: <605540.patch.4d018f89eb1e@nixpkgs.nixlore.dev>
In-Reply-To: <605540@nixpkgs.nixlore.dev>
References: <605540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605540/commits/4d018f89eb1e88bb99e207f1f4cf6c8daae97568
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/co/colordiff/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/colordiff/package.nix b/pkgs/by-name/co/colordiff/package.nix
index 17def3b74ae0..ffa4ac2ea419 100644
--- a/pkgs/by-name/co/colordiff/package.nix
+++ b/pkgs/by-name/co/colordiff/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   docbook_xml_dtd_412,
   docbook_xsl,
   perl,
@@ -21,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-ZFxBY/QrKlRC7glEGWpB/79Jup0e4RCnS82Ct6lhK4Y=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     docbook_xml_dtd_412
     docbook_xsl
@@ -29,7 +33,10 @@ stdenv.mkDerivation (finalAttrs: {
     xmlto
   ];
 
-  buildInputs = [ perl ];
+  buildInputs = [
+    bashNonInteractive # Shebang of cdiff
+    perl # Shebang of colordiff
+  ];
 
   postPatch = ''
     substituteInPlace Makefile \
