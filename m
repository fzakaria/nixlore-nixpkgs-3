From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krb5: fix build on OpenBSD
Date: Mon, 21 Dec 2026 06:13:22 +0000
Message-ID: <605356.patch.3adaf2f3e4b0@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/3adaf2f3e4b0db022ad6d95b3db546b95b89317a
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/kr/krb5/package.nix | 26 ++++++++++++++++----------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/kr/krb5/package.nix b/pkgs/by-name/kr/krb5/package.nix
index 1603c7743838..254a039b565a 100644
--- a/pkgs/by-name/kr/krb5/package.nix
+++ b/pkgs/by-name/kr/krb5/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     # vendored: https://github.com/krb5/krb5/commit/76d5e90c8a686235b27c6b3934f8295a9c619e5e
     ./add-libkrb5support-to-gssrpc-library-dependencies.patch
   ]
-  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+  ++ lib.optionals (stdenv.hostPlatform.isFreeBSD || stdenv.hostPlatform.isOpenBSD) [
     (fetchpatch {
       name = "fix-missing-ENODATA.patch";
       url = "https://cgit.freebsd.org/ports/plain/security/krb5-122/files/patch-lib_krad_packet.c?id=0501f716c4aff7880fde56e42d641ef504593b7d";
@@ -124,15 +124,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "krb5-${finalAttrs.version}/src";
 
-  postPatch = ''
-    substituteInPlace config/shlib.conf \
-      --replace "'ld " "'${stdenv.cc.targetPrefix}ld "
-  ''
-  # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
-  # necessary for FreeBSD code path in configure
-  + ''
-    substituteInPlace ./config/config.guess --replace-fail /usr/bin/uname uname
-  '';
+  postPatch =
+    # Use the compiler to link OpenBSD's per-library stack guard.
+    lib.optionalString stdenv.hostPlatform.isOpenBSD ''
+      substituteInPlace config/shlib.conf \
+        --replace-fail 'ld -Bshareable -z nodelete' '$(CC) -shared -Wl,-z,nodelete'
+    ''
+    + ''
+      substituteInPlace config/shlib.conf \
+        --replace "'ld " "'${stdenv.cc.targetPrefix}ld "
+    ''
+    # this could be accomplished by updateAutotoolsGnuConfigScriptsHook, but that causes infinite recursion
+    # necessary for FreeBSD code path in configure
+    + ''
+      substituteInPlace ./config/config.guess --replace-fail /usr/bin/uname uname
+    '';
 
   libFolders = [
     "util"
