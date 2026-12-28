From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreqos: pin BPF clang/llvm to llvmPackages_21
Date: Mon, 28 Dec 2026 14:39:42 +0000
Message-ID: <608517.patch.d6afde7bc14b@nixpkgs.nixlore.dev>
In-Reply-To: <608517@nixpkgs.nixlore.dev>
References: <608517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608517/commits/d6afde7bc14bbcec439bc7a144fe9f94a2f2c09b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiling lqos_kern.c with clang/llc >= 22 produces xdp_prog BPF bytecode that exceeds the Linux kernel BPF verifier's 1,000,000-instruction limit (-E2BIG), causing lqosd and nixosTests.libreqos to fail.

Assisted-by: Antigravity (Gemini 4 Hydrogen High)
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/li/libreqos/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libreqos/package.nix b/pkgs/by-name/li/libreqos/package.nix
index d02e6a61074d..302b15f4ad66 100644
--- a/pkgs/by-name/li/libreqos/package.nix
+++ b/pkgs/by-name/li/libreqos/package.nix
@@ -7,7 +7,6 @@
   nix-update-script,
   nixosTests,
   # bpf
-  llvmPackages,
   llvmPackages_21,
   bpftools,
   libbpf,
@@ -31,6 +30,9 @@
 }:
 
 let
+  # clang >= 22 BPF codegen hits the 1M-insn verifier limit (-E2BIG) on lqos_kern,
+  # and bindgen 0.71.1 fails with libclang >= 22 (generates 1-byte opaque structs)
+  llvmPackages = llvmPackages_21;
   pythonEnv = python3.withPackages (
     ps: with ps; [
       apscheduler
@@ -136,8 +138,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeBinaryWrapper
     pkg-config
     python3
-    # bindgen 0.71.1 fails with libclang >= 22 (generates 1-byte opaque structs)
-    (rustPlatform.bindgenHook.override { clang = llvmPackages_21.clang; })
+    (rustPlatform.bindgenHook.override { clang = llvmPackages.clang; })
   ];
 
   buildInputs = [
