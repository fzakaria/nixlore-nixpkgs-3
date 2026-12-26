From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/57] sccache: enable tests
Date: Sat, 26 Dec 2026 21:42:40 +0000
Message-ID: <607782.patch.a8c83ce762b1@nixpkgs.nixlore.dev>
In-Reply-To: <607782@nixpkgs.nixlore.dev>
References: <607782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607782/commits/a8c83ce762b1d914e39572d0a801cd66868dcf3a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit f9622bb9f2c7c1a3649460f9ee793a5b00e6b1e9)
---
 pkgs/by-name/sc/sccache/package.nix | 33 ++++++++++++++++++++++++++---
 1 file changed, 30 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
index 695a4bdca28c..d7e9e452c5d0 100644
--- a/pkgs/by-name/sc/sccache/package.nix
+++ b/pkgs/by-name/sc/sccache/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch,
   rustPlatform,
   aws-lc,
   pkg-config,
   openssl,
   zstd,
+  cacert,
   versionCheckHook,
   nix-update-script,
   distributed ? false,
@@ -26,6 +28,30 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
+  patches = [
+    # Let tests find the incremental session under cargoCheckHook's build target
+    # https://github.com/mozilla/sccache/pull/3111
+    (fetchpatch {
+      name = "tests-search-incremental-session.patch";
+      url = "https://github.com/mozilla/sccache/commit/810d3c10b24f01947c3e3d9df7513f8b20cc8835.patch";
+      hash = "sha256-6EIYuDowFuOYKQcCGMDhzXlAp/+2D1VF3Bwhv5kpOFM=";
+    })
+    # Let tests run without /usr/bin/env in the build sandbox
+    # https://github.com/mozilla/sccache/pull/3112
+    (fetchpatch {
+      name = "tests-no-usr-bin-env.patch";
+      url = "https://github.com/mozilla/sccache/commit/e32db5d5251a0a1a2199a2860f31dabcdad0e7ac.patch";
+      hash = "sha256-EC+Dg4q6kTkg4lm8ohWowupLN6Mi9Zq2lVCLget6Vqg=";
+    })
+    # Let tests build their test crate without network access
+    # https://github.com/mozilla/sccache/pull/3113
+    (fetchpatch {
+      name = "tests-vendor-itoa.patch";
+      url = "https://github.com/mozilla/sccache/commit/76bb7771c6dc0c159ad886603636a7a33b9f810b.patch";
+      hash = "sha256-1OZOlsu0TLYYp5HArYiWMtLbYTaGbMNm7Tw+wbsn7is=";
+    })
+  ];
+
   buildFeatures = lib.optionals distributed [
     "dist-client"
     "dist-server"
@@ -40,9 +66,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  # Tests fail because of client server setup which is not possible inside the
-  # pure environment, see https://github.com/mozilla/sccache/issues/460
-  doCheck = false;
+  nativeCheckInputs = lib.optionals distributed [
+    # The dist-server tests make HTTPS requests
+    cacert
+  ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
