From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krb5: 1.22.3 -> 1.22.5
Date: Tue, 15 Dec 2026 00:48:00 +0000
Message-ID: <602590.patch.0dc065d48402@nixpkgs.nixlore.dev>
In-Reply-To: <602590@nixpkgs.nixlore.dev>
References: <602590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602590/commits/0dc065d484021fffaaeefaf2ec956a3c5338eaff
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement v1.22.4: https://mailman.mit.edu/pipermail/kerberos-announce/2026q4/000214.html
announcement v1.22.5: https://mailman.mit.edu/pipermail/kerberos-announce/2026q4/000215.html
diff: https://github.com/krb5/krb5/compare/krb5-1.22.3-final...krb5-1.22.5-final

Fixes: CVE-2026-131917, CVE-2026-131918, CVE-2026-137717,
CVE-2026-138338, CVE-2026-144713, CVE-2026-144714, CVE-2026-144716,
CVE-2026-155441
---
 pkgs/by-name/kr/krb5/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/kr/krb5/package.nix b/pkgs/by-name/kr/krb5/package.nix
index 1603c7743838..14b515bffc41 100644
--- a/pkgs/by-name/kr/krb5/package.nix
+++ b/pkgs/by-name/kr/krb5/package.nix
@@ -34,22 +34,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "krb5";
-  version = "1.22.3";
+  version = "1.22.5";
 
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://kerberos.org/dist/krb5/${lib.versions.majorMinor finalAttrs.version}/krb5-${finalAttrs.version}.tar.gz";
-    hash = "sha256-/pCvhEGtn6mwZLjlMHfO+3gqlvimgnawMdxUrxeJ/ws=";
+    hash = "sha256-tGqZpeVuqPAn6TFd0KFJ83tyJX1Wxh1BXWKT1DZ09D0=";
   };
 
-  patches = [
-    # krb5 1.22.3 uses `secure_getenv` if available and falls back when it’s not. Unfortunately, this fallback is not
-    # linked everywhere it’s needed in the build. See: https://github.com/krb5/krb5/pull/1564.
-    # vendored: https://github.com/krb5/krb5/commit/76d5e90c8a686235b27c6b3934f8295a9c619e5e
-    ./add-libkrb5support-to-gssrpc-library-dependencies.patch
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+  patches = lib.optionals stdenv.hostPlatform.isFreeBSD [
     (fetchpatch {
       name = "fix-missing-ENODATA.patch";
       url = "https://cgit.freebsd.org/ports/plain/security/krb5-122/files/patch-lib_krad_packet.c?id=0501f716c4aff7880fde56e42d641ef504593b7d";
