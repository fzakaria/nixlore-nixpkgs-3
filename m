From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxlint: 1.97.0 -> 1.98.0
Date: Sun, 20 Dec 2026 02:29:40 +0000
Message-ID: <604911.patch.55806638c681@nixpkgs.nixlore.dev>
In-Reply-To: <604911@nixpkgs.nixlore.dev>
References: <604911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604911/commits/55806638c681d83ac5f54ac7b0e9055104f5d5e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxlint/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index 54a63a93f118..9b58424621e1 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -31,25 +31,25 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "oxlint";
-  version = "1.97.0";
+  version = "1.98.0";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "oxc";
     tag = "oxlint_v${finalAttrs.version}";
-    hash = "sha256-LzAIBmEPovwPF8JnzxyYUab2nP3YJJAsePURPc3zCNM=";
+    hash = "sha256-wrRqIIApLSICPcSdgSICQ85fAJzVIEGbhg+Px7ND63s=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-tpX4xVQxfBiTPky04fJmazxOXYPoMYpFL88nfRVcW14=";
+    hash = "sha256-ztVVEUABBrK6V26pJwK1edPnnBZ8PH+bHvEc6vCAd/A=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-Cd94avg5jKT5hxYD0S1pEbBS35w5FfLkjCO5EcDGh+8=";
+    hash = "sha256-XWkzfe+oYW3zcfCYF7xHEC7UJk1YSg8uwe9C9qjBt4c=";
   };
 
   dontUseCmakeConfigure = true;
