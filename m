From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] clang: set LIBCLANG_PATH in setup hook
Date: Thu, 29 Aug 2019 20:07:34 +0000
Message-ID: <67725.patch.7936b1e79f03@nixpkgs.nixlore.dev>
In-Reply-To: <67725@nixpkgs.nixlore.dev>
References: <67725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67725/commits/7936b1e79f0352f4ab92d80ad9b8157eb7c321e6
X-GitHub-Login: matthewbauer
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
index e49c8387f7ef..b5fe05821c99 100644
--- a/pkgs/development/compilers/llvm/7/clang/default.nix
+++ b/pkgs/development/compilers/llvm/7/clang/default.nix
@@ -55,6 +55,8 @@ let
 
     outputs = [ "out" "lib" "python" ];
 
+    setupHook = ../../clang-setup-hook.sh;
+
     # Clang expects to find LLVMgold in its own prefix
     postInstall = ''
       if [ -e ${llvm}/lib/LLVMgold.so ]; then
diff --git a/pkgs/development/compilers/llvm/8/clang/default.nix b/pkgs/development/compilers/llvm/8/clang/default.nix
index 6911089250e8..94b5afc14531 100644
--- a/pkgs/development/compilers/llvm/8/clang/default.nix
+++ b/pkgs/development/compilers/llvm/8/clang/default.nix
@@ -51,6 +51,8 @@ let
       ./compiler-rt-baremetal.patch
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
