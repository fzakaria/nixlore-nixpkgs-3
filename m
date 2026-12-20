From: "phuclee" <125681538+phucisstupid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mise: use rustls on Darwin for Sigstore verification
Date: Sun, 20 Dec 2026 18:13:09 +0000
Message-ID: <605148.patch.a185f239b919@nixpkgs.nixlore.dev>
In-Reply-To: <605148@nixpkgs.nixlore.dev>
References: <605148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605148/commits/a185f239b919c6c91ee537fa582d3cbddd7493f2
X-GitHub-Login: phucisstupid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220181309.PH2lgJXJo5RHA2wjdP-zSGkylppdFFesIoKekzskkmQ@z>

Assisted-by: OpenAI Codex (GPT-6.3 Astra)
---
 pkgs/by-name/mi/mise/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 22e62f822a80..8b8c8cc2a975 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -38,6 +38,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-nN/TdmKrNtQIyVhRzKlYPBEh8yGB1+CZli2fjlO/OTo=";
 
+  # https://github.com/jdx/mise/issues/16409
+  buildNoDefaultFeatures = stdenv.hostPlatform.isDarwin;
+  buildFeatures = lib.optionals stdenv.hostPlatform.isDarwin [
+    "rustls-native-roots"
+    "self_update"
+    "vfox/vendored-lua"
+  ];
+
   nativeBuildInputs = [
     cmake
     installShellFiles
@@ -213,9 +221,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # much of the suite moved into the mise-util workspace crate
     "--package=mise"
     "--package=mise-util"
-    "--all-features"
-    "--no-fail-fast"
-  ];
+  ]
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) "--all-features"
+  ++ [ "--no-fail-fast" ];
 
   # HTTP tests use mock servers that bind to localhost. Without this, darwin builds fail.
   __darwinAllowLocalNetworking = true;
