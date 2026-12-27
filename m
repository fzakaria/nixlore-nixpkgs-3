From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codon: drop
Date: Sun, 27 Dec 2026 03:42:46 +0000
Message-ID: <607882.patch.6058b1b1a2f9@nixpkgs.nixlore.dev>
In-Reply-To: <607882@nixpkgs.nixlore.dev>
References: <607882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607882/commits/6058b1b1a2f9eafd4b0c3d4eab810820997a77fb
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../Add-a-hash-to-the-googletest-binary.patch |  23 ---
 pkgs/development/compilers/codon/default.nix  | 143 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   4 -
 4 files changed, 1 insertion(+), 170 deletions(-)
 delete mode 100644 pkgs/development/compilers/codon/Add-a-hash-to-the-googletest-binary.patch
 delete mode 100644 pkgs/development/compilers/codon/default.nix

diff --git a/pkgs/development/compilers/codon/Add-a-hash-to-the-googletest-binary.patch b/pkgs/development/compilers/codon/Add-a-hash-to-the-googletest-binary.patch
deleted file mode 100644
index 5183723d3d49..000000000000
--- a/pkgs/development/compilers/codon/Add-a-hash-to-the-googletest-binary.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-From 5c158213fc3afe39ee96be84e255c12d5886ca18 Mon Sep 17 00:00:00 2001
-From: Pavel Sobolev <paveloom@riseup.net>
-Date: Sat, 1 Apr 2023 17:38:37 +0300
-Subject: [PATCH] Add a hash to the `googletest` binary.
-
----
- CMakeLists.txt | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 0a06e6f..a614025 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -434,6 +434,7 @@ include(FetchContent)
- FetchContent_Declare(
-   googletest
-   URL https://github.com/google/googletest/archive/609281088cfefc76f9d0ce82e1ff6c30cc3591e5.zip
-+  URL_HASH SHA256=5cf189eb6847b4f8fc603a3ffff3b0771c08eec7dd4bd961bfd45477dd13eb73
- )
- # For Windows: Prevent overriding the parent project's compiler/linker settings
- set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
---
-2.39.2
diff --git a/pkgs/development/compilers/codon/default.nix b/pkgs/development/compilers/codon/default.nix
deleted file mode 100644
index 253edaf33040..000000000000
--- a/pkgs/development/compilers/codon/default.nix
+++ /dev/null
@@ -1,143 +0,0 @@
-{
-  cacert,
-  cmake,
-  fetchFromGitHub,
-  git,
-  lib,
-  lld,
-  ninja,
-  nix-update-script,
-  perl,
-  python3,
-  stdenv,
-}:
-
-let
-  version = "0.16.1";
-
-  src = fetchFromGitHub {
-    owner = "exaloop";
-    repo = "codon";
-    rev = "v${version}";
-    hash = "sha256-s2GqiFcekXRts8BU5CSmTrkFZ9xLqq4A5MybhB1o1Gg=";
-  };
-
-  depsDir = "deps";
-
-  codon-llvm = stdenv.mkDerivation {
-    pname = "codon-llvm";
-    version = "unstable-2022-09-23";
-
-    src = fetchFromGitHub {
-      owner = "exaloop";
-      repo = "llvm-project";
-      rev = "55b0b8fa1c9f9082b535628fc9fa6313280c0b9a";
-      hash = "sha256-03SPQgNdrpR6/JZ5aR/ntoh/FnZvCjT/6bTAcZaFafw=";
-    };
-
-    nativeBuildInputs = [
-      cmake
-      git
-      lld
-      ninja
-      python3
-    ];
-
-    cmakeFlags = [
-      "-DLLVM_ENABLE_RTTI=ON"
-      "-DLLVM_ENABLE_TERMINFO=OFF"
-      "-DLLVM_ENABLE_ZLIB=OFF"
-      "-DLLVM_INCLUDE_TESTS=OFF"
-      "-DLLVM_TARGETS_TO_BUILD=all"
-      "-DLLVM_USE_LINKER=lld"
-      "-S ../llvm"
-    ];
-  };
-
-  codon-deps = stdenv.mkDerivation {
-    name = "codon-deps-${version}.tar.gz";
-
-    inherit src;
-
-    nativeBuildInputs = [
-      cacert
-      cmake
-      git
-      perl
-      python3
-    ];
-
-    dontBuild = true;
-
-    cmakeFlags = [
-      "-DCPM_DOWNLOAD_ALL=ON"
-      "-DCPM_SOURCE_CACHE=${depsDir}"
-      "-DLLVM_DIR=${codon-llvm}/lib/cmake/llvm"
-    ];
-
-    installPhase = ''
-      # Prune the `.git` directories
-      find ${depsDir} -name .git -type d -prune -exec rm -rf {} \;;
-      # Build a reproducible tar, per instructions at https://reproducible-builds.org/docs/archives/
-      tar --owner=0 --group=0 --numeric-owner --format=gnu \
-          --sort=name --mtime="@$SOURCE_DATE_EPOCH" \
-          -czf $out \
-            ${depsDir} \
-            cmake \
-            _deps/googletest-subbuild/googletest-populate-prefix/src/*.zip
-    '';
-
-    outputHash =
-      if stdenv.hostPlatform.isDarwin then
-        "sha256-KfemYV42xBAhsPbwTkzdc3GxCVHiWRbyUZORPWxx4vg="
-      else
-        "sha256-a1zGSpbMjfQBrcgW/aiIdKX8+uI3p/S9pgZjHe2HtWs=";
-
-    outputHashAlgo = "sha256";
-  };
-in
-stdenv.mkDerivation {
-  pname = "codon";
-
-  inherit src version;
-
-  patches = [
-    # Without the hash, CMake will try to replace the `.zip` file
-    ./Add-a-hash-to-the-googletest-binary.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    git
-    lld
-    ninja
-    perl
-    python3
-  ];
-
-  postUnpack = ''
-    mkdir -p $sourceRoot/build
-    tar -xf ${codon-deps} -C $sourceRoot/build
-  '';
-
-  cmakeFlags = [
-    "-DCPM_SOURCE_CACHE=${depsDir}"
-    "-DLLVM_DIR=${codon-llvm}/lib/cmake/llvm"
-    "-DLLVM_USE_LINKER=lld"
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    ln -s $out/lib/codon/*.dylib $out/lib/
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "High-performance, zero-overhead, extensible Python compiler using LLVM";
-    homepage = "https://docs.exaloop.io/codon";
-    maintainers = [ ];
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.all;
-    broken = true; # `codon-llvm` build fails on darwin and linux
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 69e9d78d1d2c..88ae70aec8ca 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -636,6 +636,7 @@ mapAliases {
   code-browser-qt = throw "'code-browser-qt' has been removed, as it was broken since 22.11"; # Added 2025-08-22
   codeberg-cli = throw "'codeberg-cli' has been removed, as it archived upstream. Consider using `forgejo-cli` instead."; # Added 2026-10-21
   codeberg-pages = throw "'codeberg-pages' has been removed as upstream ceased development and is unmaintained"; # Added 2026-10-22
+  codon = throw "'codon' has been removed as it was unmaintained in nixpkgs."; # Added 2026-12-27
   CoinMP = throw "'CoinMP' has been renamed to/replaced by 'coinmp'"; # Converted to throw 2025-10-27
   collada2gltf = throw "collada2gltf has been removed from Nixpkgs, as it has been unmaintained upstream for 5 years and does not build with supported GCC versions"; # Added 2025-08-08
   colloid-kde = throw "'colloid-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d411e21bb869..df7ebc39ddb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2732,10 +2732,6 @@ with pkgs;
     inherit (python3Packages) filecheck;
   };
 
-  codon = callPackage ../development/compilers/codon {
-    inherit (llvmPackages) lld stdenv;
-  };
-
   colmapWithCuda = colmap.override { cudaSupport = true; };
 
   opensplatWithRocm = opensplat.override { rocmSupport = true; };
