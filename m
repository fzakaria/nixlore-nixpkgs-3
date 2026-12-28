From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvaf: pin to llvmPackages_22
Date: Mon, 28 Dec 2026 17:16:07 +0000
Message-ID: <608581.c8158202610@nixpkgs.nixlore.dev>
In-Reply-To: <608581@nixpkgs.nixlore.dev>
References: <608581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608581#issuecomment-8158202610
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#608581](https://github.com/NixOS/nixpkgs/pull/608581)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52343044875/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · d92fa4bdfd91082f3a58f5483715dd4e6ed3f696 → d92fa4bdfd91082f3a58f5483715dd4e6ed3f696\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base d92fa4bdfd91082f3a58f5483715dd4e6ed3f696 --head d92fa4bdfd91082f3a58f5483715dd4e6ed3f696 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/op/openvaf/package.nix b/pkgs/by-name/op/openvaf/package.nix
index 5eed8cc47f9f8fec06558789e496e24a2893965a..82801879b97204ff456d3f2433965505f5d99d47 100644
--- a/pkgs/by-name/op/openvaf/package.nix
+++ b/pkgs/by-name/op/openvaf/package.nix
@@ -3,9 +3,12 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
-  llvmPackages,
+  llvmPackages_22,
 }:
 
+let
+  llvmPackages = llvmPackages_22;
+in
 rustPlatform.buildRustPackage.override { inherit (llvmPackages) stdenv; } (finalAttrs: {
   pname = "openvaf";
   version = "24.0.2";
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

🚫 → ✅ · 1 package
- `vacask`

❌ → ✅ · 1 package
- `openvaf`

---

---
### `x86_64-linux`

🚫 → ✅ · 1 package
- `vacask`

❌ → ✅ · 1 package
- `openvaf`
