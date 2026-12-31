From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgschema: 2.0.1 -> 2.1.0
Date: Thu, 31 Dec 2026 03:02:44 +0000
Message-ID: <609689.patch.db85c1deaf8c@nixpkgs.nixlore.dev>
In-Reply-To: <609689@nixpkgs.nixlore.dev>
References: <609689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609689/commits/db85c1deaf8cea290bcedd7df608bbb965d49bdc
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231030244.oyi7-9M-0sAbnlemn4HbFYo6z2e415OZX1psG20ycVo@z>

Diff: https://github.com/pgplex/pgschema/compare/v2.0.1...v2.1.0

Changelog: https://github.com/pgplex/pgschema/releases/tag/v2.1.0
---
 pkgs/by-name/pg/pgschema/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pg/pgschema/package.nix b/pkgs/by-name/pg/pgschema/package.nix
index 18635e1f2589..dd5980a60617 100644
--- a/pkgs/by-name/pg/pgschema/package.nix
+++ b/pkgs/by-name/pg/pgschema/package.nix
@@ -10,19 +10,25 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgschema";
-  version = "2.0.1";
+  version = "2.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pgplex";
     repo = "pgschema";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RUi9sRAqtmTpqTYPOwc7AY5MO8dV43t9kcVvYgL8p2c=";
+    hash = "sha256-7iDnydfl4l8i5hgy33Sl/VxRfiMvSfU0SIEONWGRkWc=";
   };
 
+  # These tests break and don't make sense for us inside of nixpkgs,
+  # as we provide the binary via ldflags
+  postPatch = ''
+    rm internal/postgres/embedded_test.go
+  '';
+
   # Adapted from $src/nix/pgschema.nix
   proxyVendor = true;
-  vendorHash = "sha256-tHz0R2NWxoecWKML8Q71Z0LZDM9DHH+bTHO3K+ekNG8=";
+  vendorHash = "sha256-JdBxOqnF0lWfYW+IBurD3yZujnb3MA4rv3r5Ncdokys=";
 
   env.CGO_ENABLED = "0";
   ldflags = [
@@ -37,7 +43,7 @@ buildGoModule (finalAttrs: {
   # Tests fail in sandbox on darwin, with:
   # Could not create shared memory segment: Cannot allocate memory
   # Failed system call was shmget(key=18446744072262306125, size=56, 03600)
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  doCheck = postgresql.doInstallCheck;
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [
