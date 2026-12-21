From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libnbd: enable structuredAttrs, modernize
Date: Mon, 21 Dec 2026 12:48:21 +0000
Message-ID: <605509.patch.3ba6184d04d6@nixpkgs.nixlore.dev>
In-Reply-To: <605509@nixpkgs.nixlore.dev>
References: <605509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605509/commits/3ba6184d04d68aeb4b0141f2186d7f3fecbd77b4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnbd/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libnbd/package.nix b/pkgs/by-name/li/libnbd/package.nix
index 22b37653cf3f..feb3c85e8394 100644
--- a/pkgs/by-name/li/libnbd/package.nix
+++ b/pkgs/by-name/li/libnbd/package.nix
@@ -15,14 +15,15 @@
   fuse3,
   gnutls,
   autoreconfHook,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libnbd";
   version = "1.22.5";
 
   src = fetchurl {
-    url = "https://download.libguestfs.org/libnbd/${lib.versions.majorMinor version}-stable/libnbd-${version}.tar.gz";
+    url = "https://download.libguestfs.org/libnbd/${lib.versions.majorMinor finalAttrs.version}-stable/libnbd-${finalAttrs.version}.tar.gz";
     hash = "sha256-y/Ria/R8jC+Zu5bHnlqM7JozNzyt6i/Bu/4E5uFbbjw=";
   };
 
@@ -66,11 +67,16 @@ stdenv.mkDerivation rec {
   installFlags = [ "bashcompdir=$(out)/share/bash-completion/completions" ];
 
   postInstall = lib.optionalString buildPythonBindings ''
-    LIBNBD_PYTHON_METADATA='${placeholder "out"}/${python3.sitePackages}/nbd-${version}.dist-info/METADATA'
+    LIBNBD_PYTHON_METADATA='${placeholder "out"}/${python3.sitePackages}/nbd-${finalAttrs.version}.dist-info/METADATA'
     install -Dm644 -T ${./libnbd-metadata} $LIBNBD_PYTHON_METADATA
-    substituteAllInPlace $LIBNBD_PYTHON_METADATA
+    substituteInPlace $LIBNBD_PYTHON_METADATA \
+      --replace-fail "@version@" "${finalAttrs.version}"
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://gitlab.com/nbdkit/libnbd";
     description = "Network Block Device client library in userspace";
@@ -95,8 +101,9 @@ stdenv.mkDerivation rec {
     ];
     platforms = with lib.platforms; linux ++ darwin;
     broken = buildOcamlBindings && !lib.versionAtLeast ocamlPackages.ocaml.version "4.05";
+    pkgConfigModules = [ "libnbd" ];
   };
-}
+})
 # TODO: package the 1.6-stable version too
 # TODO: git version needs ocaml
 # TODO: bindings for go
