From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fixup! haskell: Split boot libraries into individual outputs
Date: Thu, 05 Jul 2018 13:41:25 +0000
Message-ID: <43070.patch.beceeb74f5e0@nixpkgs.nixlore.dev>
In-Reply-To: <43070@nixpkgs.nixlore.dev>
References: <43070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43070/commits/beceeb74f5e0e50bebd1037e42ce0629e0160a18
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/7.10.3.nix | 3 +--
 pkgs/development/compilers/ghc/8.0.2.nix  | 3 +--
 pkgs/development/compilers/ghc/8.2.2.nix  | 3 +--
 pkgs/development/compilers/ghc/8.4.3.nix  | 3 +--
 pkgs/development/compilers/ghc/8.6.1.nix  | 1 +
 5 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/ghc/7.10.3.nix b/pkgs/development/compilers/ghc/7.10.3.nix
index 37f34f588054..e39cc80c8218 100644
--- a/pkgs/development/compilers/ghc/7.10.3.nix
+++ b/pkgs/development/compilers/ghc/7.10.3.nix
@@ -194,8 +194,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     inherit bootPackages;
-    inherit bootPkgs;
-    inherit targetPrefix;
+    inherit bootPkgs targetPrefix;
 
     inherit llvmPackages;
     inherit enableShared;
diff --git a/pkgs/development/compilers/ghc/8.0.2.nix b/pkgs/development/compilers/ghc/8.0.2.nix
index aa9c9f3cc72c..9216607e8290 100644
--- a/pkgs/development/compilers/ghc/8.0.2.nix
+++ b/pkgs/development/compilers/ghc/8.0.2.nix
@@ -201,8 +201,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     inherit bootPackages;
-    inherit bootPkgs;
-    inherit targetPrefix;
+    inherit bootPkgs targetPrefix;
 
     inherit llvmPackages;
     inherit enableShared;
diff --git a/pkgs/development/compilers/ghc/8.2.2.nix b/pkgs/development/compilers/ghc/8.2.2.nix
index d8b3f613e1eb..7484778e9d81 100644
--- a/pkgs/development/compilers/ghc/8.2.2.nix
+++ b/pkgs/development/compilers/ghc/8.2.2.nix
@@ -242,8 +242,7 @@ stdenv.mkDerivation rec {
 
   passthru = {
     inherit bootPackages;
-    inherit bootPkgs;
-    inherit targetPrefix;
+    inherit bootPkgs targetPrefix;
 
     inherit llvmPackages;
     inherit enableShared;
diff --git a/pkgs/development/compilers/ghc/8.4.3.nix b/pkgs/development/compilers/ghc/8.4.3.nix
index ea6bb9a758fb..1421efaefdbd 100644
--- a/pkgs/development/compilers/ghc/8.4.3.nix
+++ b/pkgs/development/compilers/ghc/8.4.3.nix
@@ -215,8 +215,7 @@ stdenv.mkDerivation (rec {
 
   passthru = {
     inherit bootPackages;
-    inherit bootPkgs;
-    inherit targetPrefix;
+    inherit bootPkgs targetPrefix;
 
     inherit llvmPackages;
     inherit enableShared;
diff --git a/pkgs/development/compilers/ghc/8.6.1.nix b/pkgs/development/compilers/ghc/8.6.1.nix
index 07b28cb1c8a4..7fc075498fd6 100644
--- a/pkgs/development/compilers/ghc/8.6.1.nix
+++ b/pkgs/development/compilers/ghc/8.6.1.nix
@@ -208,6 +208,7 @@ stdenv.mkDerivation (rec {
   '';
 
   passthru = {
+    inherit bootPackages;
     inherit bootPkgs targetPrefix;
 
     inherit llvmPackages;
