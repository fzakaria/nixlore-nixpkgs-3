From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ispc: 1.10.0 -> 1.12.0
Date: Mon, 10 Feb 2020 16:56:59 +0000
Message-ID: <79746.patch.6fffafc48ff1@nixpkgs.nixlore.dev>
In-Reply-To: <79746@nixpkgs.nixlore.dev>
References: <79746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79746/commits/6fffafc48ff1cdaafcb58b5b449391b1a97b2eb7
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ispc/default.nix | 12 ++++++++----
 pkgs/top-level/all-packages.nix             |  4 ++--
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
index c6431363ae63..cb1c39693c26 100644
--- a/pkgs/development/compilers/ispc/default.nix
+++ b/pkgs/development/compilers/ispc/default.nix
@@ -1,9 +1,9 @@
-{stdenv, fetchFromGitHub, cmake, which, m4, python, bison, flex, llvmPackages,
+{stdenv, fetchFromGitHub, cmake, which, m4, python3, bison, flex, llvmPackages,
 testedTargets ? ["sse2"] # the default test target is sse4, but that is not supported by all Hydra agents
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.10.0";
+  version = "1.12.0";
   rev = "v${version}";
 
   inherit testedTargets;
@@ -14,16 +14,20 @@ stdenv.mkDerivation rec {
     owner = "ispc";
     repo = "ispc";
     inherit rev;
-    sha256 = "1x07n2gaff3v32yvddrb659mx5gg12bnbsqbyfimp396wn04w60b";
+    sha256 = "1g0a17c1b5s0272awcg210k4lfcx857agmcm2a2a6rsh0afhmy7w";
   };
 
   doCheck = stdenv.isLinux;
 
+  # LLVM uses -Werror but also runs clang on assembly files, which
+  # makes -fno-strict-overflow break the build.
+  hardeningDisable = ["strictoverflow"];
+
   nativeBuildInputs = [ cmake ];
   buildInputs = with llvmPackages; [
     which
     m4
-    python
+    python3
     bison
     flex
     llvm
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20016724d171..d5e568e699f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12138,8 +12138,8 @@ in
   isocodes = callPackage ../development/libraries/iso-codes { };
 
   ispc = callPackage ../development/compilers/ispc {
-    llvmPackages = llvmPackages_6;
-    stdenv = llvmPackages_6.stdenv;
+    llvmPackages = llvmPackages_9;
+    stdenv = llvmPackages_9.stdenv;
   };
 
   isso = callPackage ../servers/isso { };
