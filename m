From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] openssh: 10.6p2 -> 10.7p2
Date: Mon, 28 Dec 2026 23:21:28 +0000
Message-ID: <608718.patch.c41e65831871@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/c41e6583187118799bea40d300cc2d566bd900be
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228232128.R8oRCnP612BCaGKdPJ-1mK5xBkL7QDB2kECuqQ5WNqg@z>

---
 pkgs/tools/networking/openssh/common.nix  |  7 +++++--
 pkgs/tools/networking/openssh/default.nix | 16 +++++++++++++---
 2 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 74a807716d71..1467c8a060cd 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -74,7 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
     ./dont_create_privsep_path.patch
-
+  ]
+  ++ lib.optionals (lib.versions.majorMinor version == "10.6") [
     # Fix the build with --without-openssl (linkOpenssl = false) in 10.6p2.
     (fetchpatch {
       name = "openssh-auth-passwd-include-stdlib.patch";
@@ -163,7 +164,9 @@ stdenv.mkDerivation (finalAttrs: {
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
index 8c4742c6e764..5299f2971ed6 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -9,16 +9,26 @@ let
   common = opts: callPackage (import ./common.nix opts) { };
 
   # Gets the OpenSSH mirror URL.
-  urlFor = version: "mirror://openbsd/OpenSSH/portable/openssh-${version}.tar.gz";
+  urlFor =
+    version:
+    let
+      urlBase = "mirror://openbsd/OpenSSH/portable";
+    in
+    {
+      # Version line is `OpenSSH_10.7p2, OpenSSL 3.5.10 1 Dec 2026`, seems a release mistake:
+      # https://lists.mindrot.org/pipermail/openssh-unix-dev/2026-December/043044.html
+      "10.7p2" = "${urlBase}/openssh-10.7p1.tar.gz";
+    }
+    .${version} or "${urlBase}/openssh-${version}.tar.gz";
 in
 {
   openssh = common rec {
     pname = "openssh";
-    version = "10.6p2";
+    version = "10.7p2";
 
     src = fetchurl {
       url = urlFor version;
-      hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
+      hash = "sha256-FvkQB64LlzC6+qLV8uzwheA+gV0sQoPDJbS/uyDRJGA=";
     };
 
     extraPatches = [
