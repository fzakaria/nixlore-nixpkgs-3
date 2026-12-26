From: "Hugo Martel" <hugo.martel@ens-lyon.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cling: fix build failure
Date: Sat, 26 Dec 2026 17:21:21 +0000
Message-ID: <607705.patch.4e33b85b7f2f@nixpkgs.nixlore.dev>
In-Reply-To: <607705@nixpkgs.nixlore.dev>
References: <607705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607705/commits/4e33b85b7f2f69744e65a8d9986c34d2d3400988
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting from NixOS 27.05, LLVM defaulting to >21 broke the build. This
commit pins LLVM version 21 for the build toolchain.
---
 pkgs/by-name/cl/cling/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cling/package.nix b/pkgs/by-name/cl/cling/package.nix
index f6a0f6626e34..6ca0311cc2e9 100644
--- a/pkgs/by-name/cl/cling/package.nix
+++ b/pkgs/by-name/cl/cling/package.nix
@@ -17,7 +17,10 @@
   # can affect the runtime include and lib directories Cling expects, and since
   # Cling builds against a fork of Clang we use Clang as the compiler too for
   # consistency.
-  clangStdenv,
+  # NOTE: LLVM 22 changed how C2y extension warnings are handled which triggers
+  # errors, thus we pin our LLVM toolchain to version 21
+  # https://releases.llvm.org/22.1.0/tools/clang/docs/ReleaseNotes.html#c2y-feature-support
+  llvmPackages_21,
 
   # For runtime C++ standard library
   gcc-unwrapped,
@@ -27,11 +30,11 @@
 
   # Build with libc++ (LLVM) rather than stdlibc++ (GCC).
   # This is experimental and not all features work.
-  useLLVMLibcxx ? clangStdenv.hostPlatform.isDarwin,
+  useLLVMLibcxx ? llvmPackages_21.stdenv.hostPlatform.isDarwin,
 }:
 
 let
-  stdenv = clangStdenv;
+  stdenv = llvmPackages_21.stdenv;
 
   version = "1.3";
 
