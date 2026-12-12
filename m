From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.tantivy: 0.26.2 -> 0.27.0
Date: Sat, 12 Dec 2026 17:54:16 +0000
Message-ID: <601443.patch.2db5f09b49d8@nixpkgs.nixlore.dev>
In-Reply-To: <601443@nixpkgs.nixlore.dev>
References: <601443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601443/commits/2db5f09b49d8175a070af2b732b2ae2ba41fa7ad
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/quickwit-oss/tantivy-py/compare/0.26.2...0.27.0

Changelog: https://github.com/quickwit-oss/tantivy-py/releases/tag/0.27.0
---
 pkgs/development/python-modules/tantivy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tantivy/default.nix b/pkgs/development/python-modules/tantivy/default.nix
index f16a190e7696..6e309ea707f7 100644
--- a/pkgs/development/python-modules/tantivy/default.nix
+++ b/pkgs/development/python-modules/tantivy/default.nix
@@ -15,19 +15,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tantivy";
-  version = "0.26.2";
+  version = "0.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "quickwit-oss";
     repo = "tantivy-py";
     tag = finalAttrs.version;
-    hash = "sha256-yxRwN4rR9RQKvXxPcg1bTOfmtt9bV4y8dMn54qKuUi8=";
+    hash = "sha256-S3wB5etg9ZPSCXLqEeMCjWHvXr8IhVFZMiBXebG4cV0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-uzhP5DoAiZ9cUuxmE9l805q26XHZh70eREFqpxHEIWg=";
+    hash = "sha256-ICz3hRuE5gNv73ea8iWK+5TDavgI4r6Pv2NGugPFork=";
   };
 
   nativeBuildInputs = [
