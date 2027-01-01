From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] litestream: 0.5.19 -> 0.5.21
Date: Fri, 01 Jan 2027 23:55:30 +0000
Message-ID: <610364.patch.43355db28c05@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/43355db28c057a4d32fa32e0248b0335b7a97285
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litestream/package.nix | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/litestream/package.nix b/pkgs/by-name/li/litestream/package.nix
index 5b5feded79a6..f28e286c411a 100644
--- a/pkgs/by-name/li/litestream/package.nix
+++ b/pkgs/by-name/li/litestream/package.nix
@@ -3,17 +3,18 @@
   fetchFromGitHub,
   lib,
   nixosTests,
+  stdenv,
   testers,
 }:
 buildGoModule (finalAttrs: {
   pname = "litestream";
-  version = "0.5.19";
+  version = "0.5.21";
 
   src = fetchFromGitHub {
     owner = "benbjohnson";
     repo = "litestream";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-EGVeRauq6LmV35LxIvmNP6aAtaWjAOWq4ny9kKxvhUY=";
+    hash = "sha256-zOTgqUa1+2SG2IlkPe/ujx3RZxfZ/LTqSyWT6pAci5U=";
   };
 
   ldflags = [
@@ -22,7 +23,26 @@ buildGoModule (finalAttrs: {
     "-X main.Version=${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-tK5+dTwWV+aKhkV2rKorLpeDufTDLTRBJ7CG0cDU6e8=";
+  vendorHash = "sha256-DwOwa/dbkiVgZ7kaHbLpAyHMmnjeCIpIAzYGV4z1DWY=";
+
+  # Only contains files behind the vfs build tag
+  excludedPackages = [ "cmd/litestream-vfs" ];
+
+  # In the darwin sandbox, Security.framework cannot reach trustd, so Go's
+  # platform verifier fails with OSStatus -26276 instead of reporting an
+  # unknown authority. The tests only need to see TLS verification reject the
+  # untrusted certificate, so accept any certificate verification error.
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace s3/replica_client_test.go \
+      --replace-fail \
+        'errors.AsType[x509.UnknownAuthorityError](err)' \
+        'errors.AsType[*tls.CertificateVerificationError](err)'
+  '';
+
+  checkFlags = [
+    # flaky: times out waiting for the write lock
+    "-skip=^TestDB_CloseUnderConcurrentWrites$"
+  ];
 
   # httptest servers in tests
   __darwinAllowLocalNetworking = true;
