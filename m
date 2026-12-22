From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxlint: 1.98.0 -> 1.99.0
Date: Tue, 22 Dec 2026 07:05:13 +0000
Message-ID: <605881.patch.e92bd6ab644d@nixpkgs.nixlore.dev>
In-Reply-To: <605881@nixpkgs.nixlore.dev>
References: <605881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605881/commits/e92bd6ab644d2da3075fd6a2f96d3b92fefa0fde
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ox/oxlint/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index 9b58424621e1..01d9c35b8666 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -31,25 +31,25 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "oxlint";
-  version = "1.98.0";
+  version = "1.99.0";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "oxc";
     tag = "oxlint_v${finalAttrs.version}";
-    hash = "sha256-wrRqIIApLSICPcSdgSICQ85fAJzVIEGbhg+Px7ND63s=";
+    hash = "sha256-CKGoZ0+OMI5+dltBVCHjM0ZRZWJxNaGpVJ58+oJmvUg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-ztVVEUABBrK6V26pJwK1edPnnBZ8PH+bHvEc6vCAd/A=";
+    hash = "sha256-Wi5GJqMxDBMtn1WBNOiOVwi4aTGJpZiiKQZzhk3vG9w=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-XWkzfe+oYW3zcfCYF7xHEC7UJk1YSg8uwe9C9qjBt4c=";
+    hash = "sha256-BGAaxgTS1Z8tt5zuyEfme3SApt3u45GaK9jP5xbtqz0=";
   };
 
   dontUseCmakeConfigure = true;
