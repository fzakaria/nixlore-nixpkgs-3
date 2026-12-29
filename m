From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/35] rocmPackages.llvm.clang: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:21 +0000
Message-ID: <608806.patch.1914760bd161@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/1914760bd16171bf37d0055ab0030b92090f8781
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/rocm-modules/7/llvm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/rocm-modules/7/llvm/default.nix b/pkgs/development/rocm-modules/7/llvm/default.nix
index 4fbb9fb0d1c9..deadc2a5b48c 100644
--- a/pkgs/development/rocm-modules/7/llvm/default.nix
+++ b/pkgs/development/rocm-modules/7/llvm/default.nix
@@ -557,6 +557,7 @@ overrideLlvmPackagesRocm (s: {
       libllvm = llvm;
       isClang = true;
       isGNU = false;
+      meta = clang-unwrapped.meta // llvmMeta;
     };
   compiler-rt-libc = s.prev.compiler-rt-libc.overrideAttrs (old: {
     patches = [
