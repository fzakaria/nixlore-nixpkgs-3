From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.verilogae: fix build
Date: Tue, 29 Dec 2026 16:20:33 +0000
Message-ID: <608985.c8192013211@nixpkgs.nixlore.dev>
In-Reply-To: <608985@nixpkgs.nixlore.dev>
References: <608985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608985#issuecomment-8192013211
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#608985](https://github.com/NixOS/nixpkgs/pull/608985)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52559116923/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · b12041df55187c4a398f52fab52d1946c971f989 → b12041df55187c4a398f52fab52d1946c971f989\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base b12041df55187c4a398f52fab52d1946c971f989 --head b12041df55187c4a398f52fab52d1946c971f989 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
index b94dc0a15dc211a5e50c4b33da75573742ec37d7..92645ca232771425968c004eb4490c82c154fe1e 100644
--- a/pkgs/development/python-modules/verilogae/default.nix
+++ b/pkgs/development/python-modules/verilogae/default.nix
@@ -8,12 +8,15 @@
   cargo,
   rustc,
   pkg-config,
-  llvmPackages,
+  llvmPackages_22,
   libxml2,
   ncurses,
   zlib,
 }:
-
+let
+  # pin to llvmPackages_22 because it errors with 23, https://hydra.nixos.org/build/358330535/log
+  llvmPackages = llvmPackages_22;
+in
 buildPythonPackage.override { stdenv = llvmPackages.stdenv; } rec {
   pname = "verilogae";
   version = "24.0.2mob-unstable-2026-12-02";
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
- `python314Packages.dmt-core`

❌ → ✅ · 2 packages
- `python314Packages.verilogae`
- `python315Packages.verilogae`

---

---
### `x86_64-linux`

🚫 → ✅ · 1 package
- `python314Packages.dmt-core`

❌ → ✅ · 2 packages
- `python314Packages.verilogae`
- `python315Packages.verilogae`
