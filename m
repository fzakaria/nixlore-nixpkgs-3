From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdatovka: enable strictDeps, structuredAttrs, use hash
Date: Thu, 24 Dec 2026 13:53:07 +0000
Message-ID: <606927.patch.745ca6d8f0a7@nixpkgs.nixlore.dev>
In-Reply-To: <606927@nixpkgs.nixlore.dev>
References: <606927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606927/commits/745ca6d8f0a78b2abfadf76fb57bb22ad9cccd7b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdatovka/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libdatovka/package.nix b/pkgs/by-name/li/libdatovka/package.nix
index ca5f3bc87d6f..4948ce7bac9a 100644
--- a/pkgs/by-name/li/libdatovka/package.nix
+++ b/pkgs/by-name/li/libdatovka/package.nix
@@ -18,10 +18,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://gitlab.nic.cz/datovka/libdatovka/-/archive/v${finalAttrs.version}/libdatovka-v${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-pct+COy7ibyNtwB8l/vDnEHBUEihlo5OaoXWXVRJBrQ=";
+    hash = "sha256-pct+COy7ibyNtwB8l/vDnEHBUEihlo5OaoXWXVRJBrQ=";
   };
 
-  NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
 
   configureFlags = [
     "--with-docbook-xsl-stylesheets=${docbook-xsl-nons}/xml/xsl/docbook"
@@ -31,16 +31,21 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    curl # for curl-config
+    libxml2 # for xml2-config
+    libxslt # for xsltproc
   ];
   buildInputs = [
     expat
     openssl
     libxml2
-    libxslt
     curl
     docbook-xsl-nons
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Client library for accessing SOAP services of Czech government-provided Databox information system";
     homepage = "https://gitlab.nic.cz/datovka/libdatovka";
