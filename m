From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] sequoia-wot: use OpenSSL crypto backend
Date: Sat, 05 Dec 2026 22:12:43 +0000
Message-ID: <598119.patch.b6d19a1b383d@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/b6d19a1b383d7bb7e5fa9624a4ca712a10abb913
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-wot/package.nix | 31 ++++++++++++++++---------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index 5784c8f724b4..472b4c148dfe 100644
--- a/pkgs/by-name/se/sequoia-wot/package.nix
+++ b/pkgs/by-name/se/sequoia-wot/package.nix
@@ -23,7 +23,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-14OcJHxpNDhd4EPYL2vLShc7FDNTQAihH4VCNP5z32g=";
   };
 
-  cargoHash = "sha256-P9NEJlZ4VfiBZ3e/B64tKkcy/94SaPyr8Cg3Hf9Gz0w=";
+  cargoHash = "sha256-KZvFVrPa0VV6b6HDrRBIXVg6L7upFvAx3kOIZrwKHNg=";
+
+  cargoPatches = [
+    # Add a Cargo feature for the OpenSSL backend
+    # https://gitlab.com/sequoia-pgp/sequoia-wot/-/merge_requests/158
+    (fetchpatch {
+      url = "https://gitlab.com/sequoia-pgp/sequoia-wot/-/commit/2830e2865a63b110a6ec039a93628ca2b788f855.patch";
+      hash = "sha256-LgdllxmLIFwSc8uTc7wNggJT+wmI4dTAyF9d3Tn/4j0=";
+    })
+  ];
 
   patches = [
     # Update expired test data
@@ -44,9 +53,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
     openssl
     sqlite
-  ]
-  ++ lib.optionals (!stdenv.targetPlatform.isWindows) [
-    nettle_3
   ];
 
   buildFeatures = [
@@ -54,21 +60,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # specific crypto backend. As recommended by sequoia-openpgp's crate
     # docs[1], upstream uses `target.'cfg(not(windows))'.dev-dependencies` to
     # choose a different backend when the target platform is Windows or not. We
-    # propagate this logic here as well.
+    # propagate this logic here as well. On non-Windows platforms, we use
+    # OpenSSL rather than Nettle, as sequoia-openpgp's Nettle backend does not
+    # yet support post-quantum cryptography[2].
     #
     # [1]: https://crates.io/crates/sequoia-openpgp#user-content-intermediate-crate
-    (
-      if stdenv.targetPlatform.isWindows then
-        "sequoia-openpgp/crypto-cng"
-      else
-        "sequoia-openpgp/crypto-nettle"
-    )
+    # [2]: https://gitlab.com/sequoia-pgp/sequoia/-/blob/openpgp/v2.4.0/openpgp/NEWS#L9-11
+    (if stdenv.targetPlatform.isWindows then "sequoia-openpgp/crypto-cng" else "crypto-openssl")
   ];
 
   doCheck = true;
 
   nativeCheckInputs = [ gnupg ];
 
+  checkInputs = lib.optionals (!stdenv.targetPlatform.isWindows) [
+    # Upstream's tests require the Nettle backend
+    nettle_3
+  ];
+
   # Install shell completion files and manual pages. Unfortunately it is hard to
   # predict the paths to all of these files generated during the build, and it
   # is impossible to control these using `$OUT_DIR` or alike, as implied by
