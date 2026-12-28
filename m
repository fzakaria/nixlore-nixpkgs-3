From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] openssh: respect version overrides
Date: Mon, 28 Dec 2026 23:21:33 +0000
Message-ID: <608718.patch.85fd3f367675@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/85fd3f36767590e9f021f1eca45e9b7da109be30
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228232133.6KZG-D2qPvv4sB6V7SOY8zMWbYpEEc4P5F4Bp6qQ2RM@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/tools/networking/openssh/common.nix  | 19 +++++++++---
 pkgs/tools/networking/openssh/default.nix | 38 ++++-------------------
 2 files changed, 21 insertions(+), 36 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index e5975b3e3db8..641d8df8ee34 100644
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
@@ -58,7 +58,18 @@ assert withAudit -> stdenv.hostPlatform.isLinux;
 assert withFIDO -> withSecurityKey;
 
 stdenv.mkDerivation (finalAttrs: {
-  inherit pname version src;
+  inherit pname version;
+
+  src =
+    let
+      # 10.7p2 was released as openssh-10.7p1.tar.gz
+      # https://lists.mindrot.org/pipermail/openssh-unix-dev/2026-December/043044.html
+      tarballVersion = if finalAttrs.version == "10.7p2" then "10.7p1" else finalAttrs.version;
+    in
+    fetchurl {
+      url = "mirror://openbsd/OpenSSH/portable/openssh-${tarballVersion}.tar.gz";
+      inherit hash;
+    };
 
   outputs = [
     "out"
@@ -75,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
     ./dont_create_privsep_path.patch
   ]
-  ++ lib.optionals (lib.versions.majorMinor version == "10.6") [
+  ++ lib.optionals (lib.versions.majorMinor finalAttrs.version == "10.6") [
     # Fix the build with --without-openssl (linkOpenssl = false) in 10.6p2.
     (fetchpatch {
       name = "openssh-auth-passwd-include-stdlib.patch";
@@ -165,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-libutil"
   ++ lib.optional (!linkOpenssl) "--without-openssl"
   ++ lib.optional withLdns (
-    if lib.versionAtLeast version "10.7" then "--with-experimental-ldns" else "--with-ldns"
+    if lib.versionAtLeast finalAttrs.version "10.7" then "--with-experimental-ldns" else "--with-ldns"
   )
   ++ lib.optional stdenv.hostPlatform.isOpenBSD "--with-bsd-auth"
   ++ lib.optional withLinuxMemlock "--with-linux-memlock-onfault"
diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 5299f2971ed6..737ba4c24967 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -1,35 +1,17 @@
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
-  urlFor =
-    version:
-    let
-      urlBase = "mirror://openbsd/OpenSSH/portable";
-    in
-    {
-      # Version line is `OpenSSH_10.7p2, OpenSSL 3.5.10 1 Dec 2026`, seems a release mistake:
-      # https://lists.mindrot.org/pipermail/openssh-unix-dev/2026-December/043044.html
-      "10.7p2" = "${urlBase}/openssh-10.7p1.tar.gz";
-    }
-    .${version} or "${urlBase}/openssh-${version}.tar.gz";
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
@@ -48,16 +30,12 @@ in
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
@@ -102,16 +80,12 @@ in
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
 
