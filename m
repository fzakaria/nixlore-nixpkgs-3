From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] betaflight-app: 2026.12.1 -> 2026.12.2
Date: Tue, 29 Dec 2026 06:50:39 +0000
Message-ID: <608828.patch.a60202eb677f@nixpkgs.nixlore.dev>
In-Reply-To: <608828@nixpkgs.nixlore.dev>
References: <608828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608828/commits/a60202eb677f2e4d68dc37b598eb9834a46ae687
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/betaflight-app/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/be/betaflight-app/package.nix b/pkgs/by-name/be/betaflight-app/package.nix
index 93d14e4fefa8..dc4dd467e776 100644
--- a/pkgs/by-name/be/betaflight-app/package.nix
+++ b/pkgs/by-name/be/betaflight-app/package.nix
@@ -17,23 +17,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "betaflight-app";
-  version = "2026.12.1";
+  version = "2026.12.2";
   __structuredAttrs = true;
   src = fetchFromGitHub {
     owner = "betaflight";
     repo = "betaflight-app";
     tag = "${finalAttrs.version}";
-    hash = "sha256-N233ZgcZBgfSiSCUaZhK7CUnd+kX5n7o935//EBetSY=";
+    hash = "sha256-Ix7agpGKIqMzQX8Lrif3aLP4wDDJKVJ5reuuCT4IH1g=";
   };
 
-  cargoHash = "sha256-smQSwJ6WKYEgsQ0yIq+mk4UxVrs4oYhDaqmj9YwrXAc=";
+  cargoHash = "sha256-jgsThAi0Hh8+QIT9p8E1D3ylnhj16w5czaZZUtkMbEU=";
   cargoRoot = "src-tauri";
 
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-z+5I5eC4xmqQuiffXF5qL5cPbGdpxPR6O5XvcmGT8+8=";
+    hash = "sha256-TgyqcVyAVlIq4nV2HeEIa3izmjaz1cWycoTAadroO+Y=";
     fetcherVersion = 2;
   };
 
