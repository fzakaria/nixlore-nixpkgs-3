From: "Shiphan" <140245703+Shiphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] fontc: 0.6.0 -> 1.0.0, switch to fetchFromGitHub, enable tests
Date: Wed, 09 Sep 2026 07:56:13 +0000
Message-ID: <561525.patch.83c1becfd444@nixpkgs.nixlore.dev>
In-Reply-To: <561525@nixpkgs.nixlore.dev>
References: <561525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561525/commits/83c1becfd444d3753f332e80b2bf7d31c5d6f658
X-GitHub-Login: Shiphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909075613.5-pmtyXNgstARfPbo-6K174RmzLyDIrDfj-MLl5ZArk@z>

---
 pkgs/by-name/fo/fontc/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fo/fontc/package.nix b/pkgs/by-name/fo/fontc/package.nix
index 0ce9a14fa52d..9b9728b06dca 100644
--- a/pkgs/by-name/fo/fontc/package.nix
+++ b/pkgs/by-name/fo/fontc/package.nix
@@ -1,23 +1,23 @@
 {
   lib,
   rustPlatform,
-  fetchCrate,
+  fetchFromGitHub,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fontc";
-  version = "0.6.0";
+  version = "1.0.0";
 
-  src = fetchCrate {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-TjbhVkhoIoyp6A33v/QVaNLoHxB5whT/gOlehQTUKxM=";
+  src = fetchFromGitHub {
+    owner = "googlefonts";
+    repo = "fontc";
+    tag = "fontc-v${finalAttrs.version}";
+    hash = "sha256-cFvs5ArYiL8lS2ivqs0XF7wga/U8WufXhkUp0i16CYM=";
   };
+  buildAndTestSubdir = "fontc";
 
-  cargoHash = "sha256-FLvEgIFgLE++59j5LeCRC4ptgRhAiDF7hani4Yh8kn0=";
-
-  # skip `cargo test` because source code from crates.io doesn't include necessary resources for testing
-  doCheck = false;
+  cargoHash = "sha256-xC+uQmVR9sDhmQXOX7DMFCif7KjSFpKGpXq/koTOHvw=";
 
   passthru.updateScript = nix-update-script { };
 
