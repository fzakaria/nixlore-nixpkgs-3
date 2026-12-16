From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-eval-jobs: 2.35.4 -> 2.36.0
Date: Wed, 16 Dec 2026 00:12:11 +0000
Message-ID: <603007.patch.61d65f584a71@nixpkgs.nixlore.dev>
In-Reply-To: <603007@nixpkgs.nixlore.dev>
References: <603007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603007/commits/61d65f584a7185a73231d2c3b322c02c8e4f30d0
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NixOS/nix-eval-jobs/compare/v2.35.4...v2.36.0
---
 pkgs/tools/package-management/nix-eval-jobs/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                         | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix-eval-jobs/default.nix b/pkgs/tools/package-management/nix-eval-jobs/default.nix
index d54eb745ab42..d3fe7dc3b817 100644
--- a/pkgs/tools/package-management/nix-eval-jobs/default.nix
+++ b/pkgs/tools/package-management/nix-eval-jobs/default.nix
@@ -12,7 +12,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nix-eval-jobs";
-  version = "2.35.4";
+  version = "2.36.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "NixOS";
     repo = "nix-eval-jobs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t1FbcjvTWQ1WO3hJNKN+viNXuz4BX9Pte5K4F+IJLDk=";
+    hash = "sha256-hagMdrmYvx2TunYM5u53o11/M2CYVV59BIThROt62Lo=";
   };
 
   buildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0faf80b2f067..a09c4038d40f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9553,7 +9553,7 @@ with pkgs;
     );
 
   nix-eval-jobs = callPackage ../tools/package-management/nix-eval-jobs {
-    nixComponents = nixVersions.nixComponents_2_35;
+    nixComponents = nixVersions.nixComponents_2_36;
   };
 
   nix-delegate = haskell.lib.compose.justStaticExecutables haskellPackages.nix-delegate;
