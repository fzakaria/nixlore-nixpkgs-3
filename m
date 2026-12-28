From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openssh: 10.6p2 -> 10.7p1
Date: Mon, 28 Dec 2026 19:56:31 +0000
Message-ID: <608634.patch.e608b3effc17@nixpkgs.nixlore.dev>
In-Reply-To: <608634@nixpkgs.nixlore.dev>
References: <608634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608634/commits/e608b3effc1711401572f6228872e112db052235
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228195631.wMICXuoHNR-eXT_6rEpTWhjCbpi6suQR9kjhhxOdLWE@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/tools/networking/openssh/common.nix  | 12 ++++++++++--
 pkgs/tools/networking/openssh/default.nix |  4 ++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 74a807716d71..20f6051e9b03 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -74,7 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
     ./dont_create_privsep_path.patch
-
+  ]
+  ++ lib.optionals (lib.versionOlder version "10.7") [
     # Fix the build with --without-openssl (linkOpenssl = false) in 10.6p2.
     (fetchpatch {
       name = "openssh-auth-passwd-include-stdlib.patch";
@@ -92,6 +93,11 @@ stdenv.mkDerivation (finalAttrs: {
     # and nix store doesn't allow such fancy permission bits anyway.
     ''
       substituteInPlace Makefile.in --replace-fail '$(INSTALL) -m 4711' '$(INSTALL) -m 0711'
+    ''
+    # Upstream left SSH_PORTABLE at p2 in 10.7p1
+    # https://lists.mindrot.org/pipermail/openssh-unix-dev/2026-December/043044.html
+    + lib.optionalString (version == "10.7p1") ''
+      substituteInPlace version.h --replace-fail '"p2"' '"p1"'
     '';
 
   strictDeps = true;
@@ -163,7 +169,9 @@ stdenv.mkDerivation (finalAttrs: {
   )
   ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-libutil"
   ++ lib.optional (!linkOpenssl) "--without-openssl"
-  ++ lib.optional withLdns "--with-ldns"
+  ++ lib.optional withLdns (
+    if lib.versionAtLeast version "10.7" then "--with-experimental-ldns" else "--with-ldns"
+  )
   ++ lib.optional stdenv.hostPlatform.isOpenBSD "--with-bsd-auth"
   ++ lib.optional withLinuxMemlock "--with-linux-memlock-onfault"
   ++ lib.optional withAudit "--with-audit=linux"
diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index 8c4742c6e764..5722c62bc5ba 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -14,11 +14,11 @@ in
 {
   openssh = common rec {
     pname = "openssh";
-    version = "10.6p2";
+    version = "10.7p1";
 
     src = fetchurl {
       url = urlFor version;
-      hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
+      hash = "sha256-FvkQB64LlzC6+qLV8uzwheA+gV0sQoPDJbS/uyDRJGA=";
     };
 
     extraPatches = [
