From: "Konrad Malik" <konrad.malik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litestream: 0.5.19 -> 0.5.20
Date: Mon, 14 Dec 2026 16:31:37 +0000
Message-ID: <602383.patch.c647a0f5437b@nixpkgs.nixlore.dev>
In-Reply-To: <602383@nixpkgs.nixlore.dev>
References: <602383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602383/commits/c647a0f5437bd77a6bcfd9ca043dcd117a15a8d5
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litestream/package.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/litestream/package.nix b/pkgs/by-name/li/litestream/package.nix
index 5b5feded79a6..f3a18890cca3 100644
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
+  version = "0.5.20";
 
   src = fetchFromGitHub {
     owner = "benbjohnson";
     repo = "litestream";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-EGVeRauq6LmV35LxIvmNP6aAtaWjAOWq4ny9kKxvhUY=";
+    hash = "sha256-9az7NhG9bz9rHvkUTRLgPNmrp6bLMiNYNRN0Dbs2pUo=";
   };
 
   ldflags = [
@@ -24,6 +25,23 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-tK5+dTwWV+aKhkV2rKorLpeDufTDLTRBJ7CG0cDU6e8=";
 
+  # These packages only contain files behind build tags (vfs, integration)
+  excludedPackages = [
+    "cmd/litestream-vfs"
+    "tests/integration"
+  ];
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
   # httptest servers in tests
   __darwinAllowLocalNetworking = true;
 
