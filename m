From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] openssh: rename withLdns to withExperimentalLdns
Date: Mon, 28 Dec 2026 23:21:38 +0000
Message-ID: <608718.patch.f37e444a2710@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/f37e444a271051c70b20bdd81b6ceb4b35a46971
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228232138.iJWUFbz0V0rsOJHvVbGfyCeSU--Q-QDjn4sOQu1ZlUI@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/op/openssh/generic.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
index 4f283e16c645..0159aee52307 100644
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
