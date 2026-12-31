From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] openssh: respect version overrides
Date: Thu, 31 Dec 2026 11:25:55 +0000
Message-ID: <609787.patch.422911a5653d@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/422911a5653dd4d43cbd8e9f42f04f51f20556c8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112555.paQRNZP-45VI91RYB1hlFxr9UKEj18HbFn5MkEIYv2I@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/tools/networking/openssh/common.nix  | 13 +++++++----
 pkgs/tools/networking/openssh/default.nix | 28 +++++------------------
 2 files changed, 15 insertions(+), 26 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index e5975b3e3db8..6eb97973deed 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -1,8 +1,8 @@
 {
   pname,
   version,
+  hash,
   extraDesc ? "",
-  src,
   extraPatches ? [ ],
   extraNativeBuildInputs ? [ ],
   extraConfigureFlags ? [ ],
@@ -58,7 +58,12 @@ assert withAudit -> stdenv.hostPlatform.isLinux;
 assert withFIDO -> withSecurityKey;
 
 stdenv.mkDerivation (finalAttrs: {
-  inherit pname version src;
+  inherit pname version;
+
+  src = fetchurl {
+    url = "mirror://openbsd/OpenSSH/portable/openssh-${finalAttrs.version}.tar.gz";
+    inherit hash;
+  };
 
   outputs = [
     "out"
@@ -75,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
     ./dont_create_privsep_path.patch
   ]
-  ++ lib.optionals (lib.versions.majorMinor version == "10.6") [
+  ++ lib.optionals (lib.versions.majorMinor finalAttrs.version == "10.6") [
     # Fix the build with --without-openssl (linkOpenssl = false) in 10.6p2.
     (fetchpatch {
       name = "openssh-auth-passwd-include-stdlib.patch";
@@ -165,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-libutil"
   ++ lib.optional (!linkOpenssl) "--without-openssl"
   ++ lib.optional withLdns (
-    if lib.versionAtLeast version "10.7" then "--with-experimental-ldns" else "--with-ldns"
+    if lib.versionAtLeast finalAttrs.version "10.7" then "--with-experimental-ldns" else "--with-ldns"
   )
   ++ lib.optional stdenv.hostPlatform.isOpenBSD "--with-bsd-auth"
   ++ lib.optional withLinuxMemlock "--with-linux-memlock-onfault"
diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 1d935d38f041..737ba4c24967 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -1,25 +1,17 @@
 {
   callPackage,
   lib,
-  fetchurl,
   fetchpatch,
   autoreconfHook,
 }:
 let
   common = opts: callPackage (import ./common.nix opts) { };
-
-  # Gets the OpenSSH mirror URL.
-  urlFor = version: "mirror://openbsd/OpenSSH/portable/openssh-${version}.tar.gz";
 in
 {
-  openssh = common rec {
+  openssh = common {
     pname = "openssh";
     version = "10.7p2";
-
-    src = fetchurl {
-      url = urlFor version;
-      hash = "sha256-FvkQB64LlzC6+qLV8uzwheA+gV0sQoPDJbS/uyDRJGA=";
-    };
+    hash = "sha256-FvkQB64LlzC6+qLV8uzwheA+gV0sQoPDJbS/uyDRJGA=";
 
     extraPatches = [
       # Use ssh-keysign from PATH
@@ -38,16 +30,12 @@ in
     };
   };
 
-  openssh_hpn = common rec {
+  openssh_hpn = common {
     pname = "openssh-with-hpn";
     version = "10.6p2";
+    hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
     extraDesc = " with high performance networking patches";
 
-    src = fetchurl {
-      url = urlFor version;
-      hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
-    };
-
     extraPatches =
       let
         urlBase = "https://raw.githubusercontent.com/freebsd/freebsd-ports/b8d0a9401efe21977c43c0f60cf534042a070f56/security/openssh-portable/files";
@@ -92,16 +80,12 @@ in
     };
   };
 
-  openssh_gssapi = common rec {
+  openssh_gssapi = common {
     pname = "openssh-with-gssapi";
     version = "10.6p2";
+    hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
     extraDesc = " with GSSAPI support";
 
-    src = fetchurl {
-      url = urlFor version;
-      hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
-    };
-
     extraPatches = [
       ./ssh-keysign-8.5.patch
 
