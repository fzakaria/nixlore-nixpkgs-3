From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix llvm-general build
Date: Sat, 14 Jun 2014 23:25:27 +0000
Message-ID: <2941.patch.447fbbb7ef5b@nixpkgs.nixlore.dev>
In-Reply-To: <2941@nixpkgs.nixlore.dev>
References: <2941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2941/commits/447fbbb7ef5ba8bd2a9688d8dbdfc96a65f01773
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/haskell/llvm-general-pure/3.3.8.2.nix | 1 +
 pkgs/development/libraries/haskell/llvm-general-pure/3.4.2.2.nix | 1 +
 pkgs/development/libraries/haskell/llvm-general/3.3.8.2.nix      | 1 +
 pkgs/development/libraries/haskell/llvm-general/3.4.2.2.nix      | 1 +
 4 files changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/haskell/llvm-general-pure/3.3.8.2.nix b/pkgs/development/libraries/haskell/llvm-general-pure/3.3.8.2.nix
index 0a8f455d9713..bd1e8ba091e9 100644
--- a/pkgs/development/libraries/haskell/llvm-general-pure/3.3.8.2.nix
+++ b/pkgs/development/libraries/haskell/llvm-general-pure/3.3.8.2.nix
@@ -12,6 +12,7 @@ cabal.mkDerivation (self: {
     testFrameworkQuickcheck2
   ];
   doCheck = false;
+  noHaddock = true;
   meta = {
     description = "Pure Haskell LLVM functionality (no FFI)";
     license = self.stdenv.lib.licenses.bsd3;
diff --git a/pkgs/development/libraries/haskell/llvm-general-pure/3.4.2.2.nix b/pkgs/development/libraries/haskell/llvm-general-pure/3.4.2.2.nix
index bfa0ed43d0e2..702e3df9ee8e 100644
--- a/pkgs/development/libraries/haskell/llvm-general-pure/3.4.2.2.nix
+++ b/pkgs/development/libraries/haskell/llvm-general-pure/3.4.2.2.nix
@@ -12,6 +12,7 @@ cabal.mkDerivation (self: {
     testFrameworkQuickcheck2
   ];
   doCheck = false;
+  noHaddock = true;
   meta = {
     description = "Pure Haskell LLVM functionality (no FFI)";
     license = self.stdenv.lib.licenses.bsd3;
diff --git a/pkgs/development/libraries/haskell/llvm-general/3.3.8.2.nix b/pkgs/development/libraries/haskell/llvm-general/3.3.8.2.nix
index 2eb0a2c5d206..4bc954af209d 100644
--- a/pkgs/development/libraries/haskell/llvm-general/3.3.8.2.nix
+++ b/pkgs/development/libraries/haskell/llvm-general/3.3.8.2.nix
@@ -16,6 +16,7 @@ cabal.mkDerivation (self: {
   ];
   buildTools = [ llvmConfig ];
   doCheck = false;
+  noHaddock = true;
   meta = {
     description = "General purpose LLVM bindings";
     license = self.stdenv.lib.licenses.bsd3;
diff --git a/pkgs/development/libraries/haskell/llvm-general/3.4.2.2.nix b/pkgs/development/libraries/haskell/llvm-general/3.4.2.2.nix
index 43a346ebf191..0f36c4e1e298 100644
--- a/pkgs/development/libraries/haskell/llvm-general/3.4.2.2.nix
+++ b/pkgs/development/libraries/haskell/llvm-general/3.4.2.2.nix
@@ -16,6 +16,7 @@ cabal.mkDerivation (self: {
   ];
   buildTools = [ llvmConfig ];
   doCheck = false;
+  noHaddock = true;
   meta = {
     description = "General purpose LLVM bindings";
     license = self.stdenv.lib.licenses.bsd3;
