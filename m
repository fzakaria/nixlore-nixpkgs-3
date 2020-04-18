From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] clang: set LIBCLANG_PATH in setup hook
Date: Sat, 18 Apr 2020 10:18:04 +0000
Message-ID: <85489.patch.89ab2a12fd61@nixpkgs.nixlore.dev>
In-Reply-To: <85489@nixpkgs.nixlore.dev>
References: <85489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85489/commits/89ab2a12fd61809d3a8e6d33b86a9c79cfdb8ca0
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust’s clang-sys has a few ways to handle this:

> libclang shared libraries will be searched for in the following directories:

> the directory provided by the LIBCLANG_PATH environment variable
> the bin and lib directories in the directory provided by llvm-config --libdir
> the directories provided by LD_LIBRARY_PATH environment variable
> a list of likely directories for the target platform (e.g., /usr/local/lib on Linux)
> macOS only: the toolchain directory in the directory provided by xcode-select --print-path

The other methods don’t work. LLVM still does not support pkg-config,
llvm-config won’t have the libclang because we build clang and llvm
separately, and LD_LIBRARY_PATH shouldn’t be messed with.

More discussion here:

https://discourse.nixos.org/t/how-to-correctly-populate-a-clang-and-llvm-development-environment-using-nix-shell/3864/2
---
 pkgs/development/compilers/llvm/7/clang/default.nix | 2 ++
 pkgs/development/compilers/llvm/8/clang/default.nix | 2 ++
 pkgs/development/compilers/llvm/clang-setup-hook.sh | 1 +
 3 files changed, 5 insertions(+)
 create mode 100644 pkgs/development/compilers/llvm/clang-setup-hook.sh

diff --git a/pkgs/development/compilers/llvm/7/clang/default.nix b/pkgs/development/compilers/llvm/7/clang/default.nix
index 18ea46ea39c4..2eddde7cd5e2 100644
--- a/pkgs/development/compilers/llvm/7/clang/default.nix
+++ b/pkgs/development/compilers/llvm/7/clang/default.nix
@@ -60,6 +60,8 @@ let
 
     outputs = [ "out" "lib" "python" ];
 
+    setupHook = ../../clang-setup-hook.sh;
+
     # Clang expects to find LLVMgold in its own prefix
     postInstall = ''
       if [ -e ${llvm}/lib/LLVMgold.so ]; then
diff --git a/pkgs/development/compilers/llvm/8/clang/default.nix b/pkgs/development/compilers/llvm/8/clang/default.nix
index 3b398628e567..6a74508f6b3e 100644
--- a/pkgs/development/compilers/llvm/8/clang/default.nix
+++ b/pkgs/development/compilers/llvm/8/clang/default.nix
@@ -54,6 +54,8 @@ let
       ./HIP-use-PATH-8.patch
     ];
 
+    setupHook = ../../clang-setup-hook.sh;
+
     postPatch = ''
       sed -i -e 's/DriverArgs.hasArg(options::OPT_nostdlibinc)/true/' \
              -e 's/Args.hasArg(options::OPT_nostdlibinc)/true/' \
diff --git a/pkgs/development/compilers/llvm/clang-setup-hook.sh b/pkgs/development/compilers/llvm/clang-setup-hook.sh
new file mode 100644
index 000000000000..281f3d0a18f3
--- /dev/null
+++ b/pkgs/development/compilers/llvm/clang-setup-hook.sh
@@ -0,0 +1 @@
+export LIBCLANG_PATH="@lib@/lib"
