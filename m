From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreqos: pin bindgenHook to llvmPackages_21
Date: Mon, 28 Dec 2026 13:38:10 +0000
Message-ID: <608458.c8152079892@nixpkgs.nixlore.dev>
In-Reply-To: <608458@nixpkgs.nixlore.dev>
References: <608458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608458#issuecomment-8152079892
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `npb` result for [#608458](https://github.com/NixOS/nixpkgs/pull/608458)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52298245118/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 2ce127993f5ef271ca4a711595a7a78c77d6382d → 2ce127993f5ef271ca4a711595a7a78c77d6382d\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 2ce127993f5ef271ca4a711595a7a78c77d6382d --head 2ce127993f5ef271ca4a711595a7a78c77d6382d --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/li/libreqos/package.nix b/pkgs/by-name/li/libreqos/package.nix
index 1d359dfa54d500146d0021eb82dd5b4dac501db9..d02e6a61074d6b331a81b107d431b3550b82b2d1 100644
--- a/pkgs/by-name/li/libreqos/package.nix
+++ b/pkgs/by-name/li/libreqos/package.nix
@@ -8,6 +8,7 @@
   nixosTests,
   # bpf
   llvmPackages,
+  llvmPackages_21,
   bpftools,
   libbpf,
   elfutils,
@@ -135,7 +136,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeBinaryWrapper
     pkg-config
     python3
-    rustPlatform.bindgenHook
+    # bindgen 0.71.1 fails with libclang >= 22 (generates 1-byte opaque structs)
+    (rustPlatform.bindgenHook.override { clang = llvmPackages_21.clang; })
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

🚫 → ❌ · 1 package
- `libreqos.tests.libreqos`

❌ → ✅ · 1 package
- `libreqos`

---

---
### `x86_64-linux`

🚫 → ❌ · 1 package
- `libreqos.tests.libreqos`

❌ → ✅ · 1 package
- `libreqos`
