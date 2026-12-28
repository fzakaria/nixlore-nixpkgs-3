From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreqos: pin BPF clang/llvm to llvmPackages_21
Date: Mon, 28 Dec 2026 15:35:57 +0000
Message-ID: <608517.c8155398058@nixpkgs.nixlore.dev>
In-Reply-To: <608517@nixpkgs.nixlore.dev>
References: <608517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608517#issuecomment-8155398058
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#608517](https://github.com/NixOS/nixpkgs/pull/608517)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52318446816/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · de11674b541c6e319600d9c5c51154757bfcd1ee → de11674b541c6e319600d9c5c51154757bfcd1ee\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base de11674b541c6e319600d9c5c51154757bfcd1ee --head de11674b541c6e319600d9c5c51154757bfcd1ee --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/li/libreqos/package.nix b/pkgs/by-name/li/libreqos/package.nix
index d02e6a61074d6b331a81b107d431b3550b82b2d1..302b15f4ad668e27276ae5cb0725914e7169a7a4 100644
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
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 1 package
- `libreqos`

❌ → ✅ · 1 package
- `libreqos.tests.libreqos`

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `libreqos`

❌ → ✅ · 1 package
- `libreqos.tests.libreqos`
