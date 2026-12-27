From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iredis: fix build
Date: Sun, 27 Dec 2026 04:52:33 +0000
Message-ID: <607895.c8112274227@nixpkgs.nixlore.dev>
In-Reply-To: <607895@nixpkgs.nixlore.dev>
References: <607895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607895#issuecomment-8112274227
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#607895](https://github.com/NixOS/nixpkgs/pull/607895)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52057912392/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07 → 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07 --head 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/ir/iredis/package.nix b/pkgs/by-name/ir/iredis/package.nix
index 698ae6d625c878867d242f0abf7254e43ab0579a..6a2558d0803853f5f52c010dc7c0e0f969c822c8 100644
--- a/pkgs/by-name/ir/iredis/package.nix
+++ b/pkgs/by-name/ir/iredis/package.nix
@@ -20,6 +20,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonRelaxDeps = [
     "packaging"
+    "python-dateutil"
     "redis"
   ];
 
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

❌ → ✅ · 1 package
- `iredis`

---

---
### `x86_64-linux`

❌ → ✅ · 1 package
- `iredis`
