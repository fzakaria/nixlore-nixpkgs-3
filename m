From: "Tristan Ross" <rosscomputerguy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_git: 24.0.0-unstable-2026-12-06 -> 24.0.0-unstable-2026-12-13
Date: Mon, 14 Dec 2026 03:33:58 +0000
Message-ID: <602172.patch.1a0c98e65205@nixpkgs.nixlore.dev>
In-Reply-To: <602172@nixpkgs.nixlore.dev>
References: <602172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602172/commits/1a0c98e65205172a108671242e5bbebd257a2918
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214033358.7RZ8oiGKf-8q6QEi3KT3JPHxBzOc8XLWIHQMmCvfZ40@z>

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 2 ++
 pkgs/development/compilers/llvm/common/patches.nix      | 1 +
 pkgs/development/compilers/llvm/default.nix             | 6 +++---
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 1ee5a25137fd..9c0e1ba219ed 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -168,6 +168,8 @@ stdenv.mkDerivation (
       # !!! TODO: look into upstreaming this patch
       (getVersionFile "llvm/llvm-lit-cfg-add-libs-to-dylib-path.patch")
 
+    ]
+    ++ lib.optionals (lib.versionOlder release_version "24") [
       # `lit` has a mode where it executes run lines as a shell script which is
       # constructs; this is problematic for macOS because it means that there's
       # another process in between `lit` and the binaries being tested. As noted
diff --git a/pkgs/development/compilers/llvm/common/patches.nix b/pkgs/development/compilers/llvm/common/patches.nix
index 3bf9ddf307ae..e99d4ae8c5e2 100644
--- a/pkgs/development/compilers/llvm/common/patches.nix
+++ b/pkgs/development/compilers/llvm/common/patches.nix
@@ -150,6 +150,7 @@
   "llvm/lit-shell-script-runner-set-dyld-library-path.patch" = [
     {
       after = "22";
+      before = "24";
       path = ../22;
     }
     {
diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 78cd0491054d..668b25399780 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -28,9 +28,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.6".officialRelease.sha256 = "sha256-zhZdCo2xbt9G9wKTsLsjDZcdA+zn+fi9ygd0hkNe3Rc=";
     "24.0.0-git".gitRelease = {
-      rev = "50f5877f083e1a37a3a9f584f6b8ddeb769698c6";
-      rev-version = "24.0.0-unstable-2026-12-06";
-      sha256 = "sha256-nFBc0ApEfYWFSjVahuBZns72+cbn5emfhGMp4wO0DOQ=";
+      rev = "0858176afd64e98867971256a24dd1d988404500";
+      rev-version = "24.0.0-unstable-2026-12-13";
+      sha256 = "sha256-zLQEmOzfFmnV+nvu73C9ajyiJWX9/OMvu3d2KPhSiaI=";
     };
   }
   // llvmVersions;
