From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdatovka: add pkgConfigModules/testMetaPkgConfig
Date: Fri, 25 Dec 2026 11:30:14 +0000
Message-ID: <607191.patch.7a83358e869f@nixpkgs.nixlore.dev>
In-Reply-To: <607191@nixpkgs.nixlore.dev>
References: <607191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607191/commits/7a83358e869f933fbaa15eb995bf2783fd9411d5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdatovka/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libdatovka/package.nix b/pkgs/by-name/li/libdatovka/package.nix
index 4948ce7bac9a..3d8d60505b30 100644
--- a/pkgs/by-name/li/libdatovka/package.nix
+++ b/pkgs/by-name/li/libdatovka/package.nix
@@ -10,6 +10,7 @@
   libxslt,
   curl,
   docbook-xsl-nons,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -46,11 +47,14 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   __structuredAttrs = true;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Client library for accessing SOAP services of Czech government-provided Databox information system";
     homepage = "https://gitlab.nic.cz/datovka/libdatovka";
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.ovlach ];
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "libdatovka" ];
   };
 })
