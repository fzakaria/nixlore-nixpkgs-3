From: "silenium-dev" <me@silenium-dev.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm: 12.9.0 -> 12.30.1
Date: Thu, 24 Dec 2026 23:38:27 +0000
Message-ID: <607085.patch.9d3ee228e516@nixpkgs.nixlore.dev>
In-Reply-To: <607085@nixpkgs.nixlore.dev>
References: <607085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607085/commits/9d3ee228e5162c593b44fdfc4040f008087eafe9
X-GitHub-Login: silenium-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: silenium-dev <me@silenium-dev.net>
---
 .../tools/pnpm/12-bump-webpki.patch           | 44 -------------------
 pkgs/development/tools/pnpm/default.nix       | 21 ++-------
 pkgs/development/tools/pnpm/generic-rust.nix  |  2 +
 3 files changed, 5 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/development/tools/pnpm/12-bump-webpki.patch

diff --git a/pkgs/development/tools/pnpm/12-bump-webpki.patch b/pkgs/development/tools/pnpm/12-bump-webpki.patch
deleted file mode 100644
index efaf382b5225..000000000000
--- a/pkgs/development/tools/pnpm/12-bump-webpki.patch
+++ /dev/null
@@ -1,44 +0,0 @@
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -7702,9 +7702,9 @@
- 
- [[package]]
- name = "rustls-webpki"
--version = "0.103.15"
-+version = "0.103.16"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "f3c3cf1d8b1e7d4927e2d154c3fcb02979afb9939629c62cd9048d4f07b60ac2"
-+checksum = "4443b1b6d39d7c663139942cc4558262562d2c84123bb6282ef177009ca8b281"
- dependencies = [
-  "aws-lc-rs",
-  "ring",
-@@ -9859,9 +9859,9 @@
- 
- [[package]]
- name = "webpki-root-certs"
--version = "1.0.9"
-+version = "1.0.10"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "b96554aa2acc8ccdb7e1c9a58a7a68dd5d13bccc69cd124cb09406db612a1c9b"
-+checksum = "58ec80e73fd8baf57bf0d9615554c75348bda990d6d5bbeab964dd068319fecb"
- dependencies = [
-  "rustls-pki-types",
- ]
-@@ -9872,14 +9872,14 @@
- source = "registry+https://github.com/rust-lang/crates.io-index"
- checksum = "521bc38abb08001b01866da9f51eb7c5d647a19260e00054a8c7fd5f9e57f7a9"
- dependencies = [
-- "webpki-roots 1.0.8",
-+ "webpki-roots 1.0.10",
- ]
- 
- [[package]]
- name = "webpki-roots"
--version = "1.0.8"
-+version = "1.0.10"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "bf85cb06032201fa7c6f829d7db5a7e5aa45bcc0655327713065f6f0576731bf"
-+checksum = "1c1c8e20c8a38fc7d65abfe74eb7280e4aa667e8eec8bc84996d2874810748d9"
- dependencies = [
-  "rustls-pki-types",
- ]
diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 9813553561ca..02b031c1f611 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -62,24 +62,9 @@ let
       hash = "sha256-gNs8Vqk+kVJo6eD0TPmN9BvoEaABS8Abu5wacy/CEc8=";
     };
     "12" = {
-      version = "12.9.0";
-      srcHash = "sha256-lcs9nh9GIKfy5QYabUCj/pIpePAjLeeKBlu4UKm8zgM=";
-      cargoHash = "sha256-Kyow1HuClzc8qBh1GUUaboOB28ut321hUNVSzctyKEE=";
-      patches = [
-        (fetchpatch {
-          name = "CVE-2026-145650.patch";
-          url = "https://github.com/pnpm/pnpm/commit/6bfdae0fbb280b0774e1e8a2cf75932692e81cf8.patch?full_index=1";
-          excludes = [
-            ".changeset/*"
-            "*/tests/*"
-            "*/tests.rs"
-          ];
-          hash = "sha256-1drm6HKIeC83aNS9dJyBTlZA4q3M1zeIGWsJgV2TD0M=";
-        })
-      ];
-      # webpki-root-certs 1.0.10 removes emSign ECC Root CA - G3.
-      # rustls-webpki 0.103.16 blocks the revoked eMudhra intermediates.
-      cargoPatches = [ ./12-bump-webpki.patch ];
+      version = "12.30.1";
+      srcHash = "sha256-b7y8rOAfOlvw7aZl4pXfrq9K00WzjV60y6gdpXPCfvM=";
+      cargoHash = "sha256-pz72yyYtpwVgoySuBEZkhP2KaxAyzZVRUR2KxZn6C70=";
     };
   };
 
diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
index 61a702bd9459..77b490af1a6b 100644
--- a/pkgs/development/tools/pnpm/generic-rust.nix
+++ b/pkgs/development/tools/pnpm/generic-rust.nix
@@ -12,6 +12,7 @@
   testers,
   tests,
   writeScript,
+  zstd,
 
   version,
   srcHash,
@@ -48,6 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     aws-lc
     sqlite
+    zstd
   ];
 
   postPatch = ''
