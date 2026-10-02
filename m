From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap: fix static Cyrus SASL linking
Date: Fri, 02 Oct 2026 17:39:24 +0000
Message-ID: <569524.patch.781c045b7a50@nixpkgs.nixlore.dev>
In-Reply-To: <569524@nixpkgs.nixlore.dev>
References: <569524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569524/commits/781c045b7a506ce5fd6cf216f718ffb21f9f7fdd
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static Cyrus SASL embeds its Berkeley DB and OpenSSL-backed plugins
into libsasl2.a. OpenLDAP's configure check only links -lsasl2, so it
mistakes unresolved plugin symbols for a missing Cyrus SASL library.

Provide the private libraries through LIBS for static targets only. This
keeps dynamic builds unchanged and supplies the dependencies after
-lsasl2 during detection and final linkage.
---
 pkgs/by-name/op/openldap/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index 0b005cc40383..19c5a414189e 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -87,7 +87,13 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isFreeBSD "--with-pic";
 
-  env.NIX_CFLAGS_COMPILE = toString [ "-DLDAPI_SOCK=\"/run/openldap/ldapi\"" ];
+  env = {
+    NIX_CFLAGS_COMPILE = toString [ "-DLDAPI_SOCK=\"/run/openldap/ldapi\"" ];
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isStatic {
+    # Static Cyrus SASL embeds plugins that depend on Berkeley DB and OpenSSL.
+    LIBS = "-ldb -lcrypto";
+  };
 
   makeFlags = [
     "CC=${stdenv.cc.targetPrefix}cc"
