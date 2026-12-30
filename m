From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] openssh: rename withLdns to withExperimentalLdns
Date: Wed, 30 Dec 2026 06:41:55 +0000
Message-ID: <609315.patch.975743a67227@nixpkgs.nixlore.dev>
In-Reply-To: <609315@nixpkgs.nixlore.dev>
References: <609315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609315/commits/975743a67227c7c8d46ddc2fac1d057a3bcb2f43
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit b4876b5722e4a1e8547b442f275b5a9f98ac8096)
---
 pkgs/by-name/op/openssh/generic.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
index f4a17b7d0ecd..be0aa4676dd9 100644
--- a/pkgs/by-name/op/openssh/generic.nix
+++ b/pkgs/by-name/op/openssh/generic.nix
@@ -32,6 +32,9 @@
   etcDir ? "/etc/ssh",
   withKerberos ? false,
   withLdns ? false,
+  withExperimentalLdns ?
+    lib.warnIf withLdns "openssh: `withLdns` has been renamed to `withExperimentalLdns`"
+      withLdns,
   withSelinux ? false,
   libselinux,
   bashNonInteractive,
@@ -123,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ [ (if linkOpenssl then openssl else libxcrypt) ]
   ++ lib.optional withFIDO libfido2
   ++ lib.optional withKerberos krb5
-  ++ lib.optional withLdns ldns
+  ++ lib.optional withExperimentalLdns ldns
   ++ lib.optional withPAM pam
   ++ lib.optional withSelinux libselinux
   ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive
@@ -147,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
     // lib.optionalAttrs stdenv.hostPlatform.isStatic {
       NIX_LDFLAGS = lib.concatStringsSep " " (
         lib.optional withKerberos "-lkeyutils"
-        ++ lib.optional withLdns "-lcrypto"
+        ++ lib.optional withExperimentalLdns "-lcrypto"
         ++ lib.optionals withAudit [
           "-laudit"
           "-lcap-ng"
@@ -175,7 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
   )
   ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-libutil"
   ++ lib.optional (!linkOpenssl) "--without-openssl"
-  ++ lib.optional withLdns (
+  ++ lib.optional withExperimentalLdns (
     if lib.versionAtLeast finalAttrs.version "10.7" then "--with-experimental-ldns" else "--with-ldns"
   )
   ++ lib.optional stdenv.hostPlatform.isOpenBSD "--with-bsd-auth"
