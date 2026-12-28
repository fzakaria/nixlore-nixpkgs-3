From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] openssh: add updateScript, link changelog to release
Date: Mon, 28 Dec 2026 23:21:40 +0000
Message-ID: <608718.patch.4a691b052484@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/4a691b0524848479ac9cf022bffb57b3bed6d7fe
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228232140.SJALSel04KcK0soOGEf3pLwTftlO4dO1KYTwwf1Ywlk@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/openssh/generic.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
index 8c21d8e3b1c4..4f283e16c645 100644
--- a/pkgs/by-name/op/openssh/generic.nix
+++ b/pkgs/by-name/op/openssh/generic.nix
@@ -6,7 +6,7 @@
   extraPatches ? _: [ ],
   extraConfigureFlags ? [ ],
   maintainers ? _: [ ],
-}:
+}@args:
 
 {
   lib,
@@ -16,6 +16,7 @@
   pkgs,
   fetchurl,
   fetchpatch,
+  directoryListingUpdater,
   autoreconfHook,
   withAudit ? false,
   audit,
@@ -58,6 +59,7 @@ assert withFIDO -> withSecurityKey;
 
 stdenv.mkDerivation (finalAttrs: {
   inherit pname version;
+  pos = builtins.unsafeGetAttrPos "version" args;
 
   src = fetchurl {
     url = "mirror://openbsd/OpenSSH/portable/openssh-${finalAttrs.version}.tar.gz";
@@ -281,6 +283,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit withKerberos;
+    updateScript = directoryListingUpdater {
+      pname = "openssh";
+      url = "https://cdn.openbsd.org/pub/OpenBSD/OpenSSH/portable/";
+      # Skip openssh-*-vs-openbsd.diff.gz
+      extraRegex = "[\\d.]+p\\d+";
+    };
     tests =
       let
         withThisSsh =
@@ -309,7 +317,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Implementation of the SSH protocol${extraDesc}";
     homepage = "https://www.openssh.com/";
-    changelog = "https://www.openssh.com/releasenotes.html";
+    changelog = "https://www.openssh.com/releasenotes.html#${finalAttrs.version}";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.unix ++ lib.platforms.windows;
     maintainers = maintainers lib;
