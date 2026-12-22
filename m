From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxfmt: 0.82.0 -> 0.84.0
Date: Tue, 22 Dec 2026 07:05:11 +0000
Message-ID: <605880.patch.ae04b619084a@nixpkgs.nixlore.dev>
In-Reply-To: <605880@nixpkgs.nixlore.dev>
References: <605880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605880/commits/ae04b619084a8e2136f97f8e6884cf28de13ef01
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxfmt/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ox/oxfmt/package.nix b/pkgs/by-name/ox/oxfmt/package.nix
index 72e0606b042b..d44199ed95b3 100644
--- a/pkgs/by-name/ox/oxfmt/package.nix
+++ b/pkgs/by-name/ox/oxfmt/package.nix
@@ -24,7 +24,7 @@ in
 # Build the upstream npm CLI to retain Prettier support alongside the Rust formatter.
 stdenv.mkDerivation (finalAttrs: {
   pname = "oxfmt";
-  version = "0.82.0";
+  version = "0.84.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -33,12 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "oxc-project";
     repo = "oxc";
     tag = "oxfmt_v${finalAttrs.version}";
-    hash = "sha256-LzAIBmEPovwPF8JnzxyYUab2nP3YJJAsePURPc3zCNM=";
+    hash = "sha256-CKGoZ0+OMI5+dltBVCHjM0ZRZWJxNaGpVJ58+oJmvUg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-tpX4xVQxfBiTPky04fJmazxOXYPoMYpFL88nfRVcW14=";
+    hash = "sha256-Wi5GJqMxDBMtn1WBNOiOVwi4aTGJpZiiKQZzhk3vG9w=";
   };
 
   pnpmWorkspaces = [ "oxfmt-app" ];
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-aipTMXaWN9viA9g4st1hRkKjcXkAXVLbQMaTONHRq8o=";
+    hash = "sha256-/br53f/168bQry4nsde9J7h4XTvYGmJLCmc37sxREec=";
   };
 
   nativeBuildInputs = [
