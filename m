From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly-iii-data-importer: 2.3.10 -> 2.3.12
Date: Thu, 17 Dec 2026 13:21:31 +0000
Message-ID: <603768.patch.97892e6a6752@nixpkgs.nixlore.dev>
In-Reply-To: <603768@nixpkgs.nixlore.dev>
References: <603768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603768/commits/97892e6a6752a60bf7bea35e321fed0aee821a56
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 303debe753340473e48bc75f951eb44eed0a8db3)
---
 pkgs/by-name/fi/firefly-iii-data-importer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
index 0e755dee41d9..757d9ccfac1a 100644
--- a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
+++ b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
@@ -16,14 +16,14 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "firefly-iii-data-importer";
-  version = "2.3.10";
+  version = "2.3.12";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "firefly-iii";
     repo = "data-importer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bmg7ZAKMfngkFn781H8a6eXLG1fk3838vroL+EtxkV0=";
+    hash = "sha256-VGF925HTGfwqmENTd0XOV1yOj95AggLr+yLpfxndRrM=";
   };
 
   buildInputs = [ php ];
@@ -43,12 +43,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   composerStrictValidation = true;
   strictDeps = true;
 
-  vendorHash = "sha256-QEel5tn3PNi5BObFT+gN+eAg+7jIY7RKY763H2lDdOs=";
+  vendorHash = "sha256-kBRH1Wlyz0z04iuDD59hnDI4leBtbWBvL0HSFNDllgo=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "${finalAttrs.pname}-npm-deps";
-    hash = "sha256-zG9j+oI6AhyN1kJEmpm05qI0wua09pcSO6W9L4HrVjw=";
+    hash = "sha256-ry6o5IEUZqx7FTwUSRYX50vmHjy4NJvjYGp+pCCmssY=";
   };
 
   composerRepository = php.mkComposerRepository {
