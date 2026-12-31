From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-brush: 2.34.0 -> 2.35.0
Date: Thu, 31 Dec 2026 03:49:47 +0000
Message-ID: <609698.c8243440569@nixpkgs.nixlore.dev>
In-Reply-To: <609698@nixpkgs.nixlore.dev>
References: <609698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609698#issuecomment-8243440569
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#609698](https://github.com/NixOS/nixpkgs/pull/609698)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52895454162/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 4c87f47598375eb745f77380c6140ee000213dff → 4c87f47598375eb745f77380c6140ee000213dff\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 4c87f47598375eb745f77380c6140ee000213dff --head 4c87f47598375eb745f77380c6140ee000213dff --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/op/open-brush/package.nix b/pkgs/by-name/op/open-brush/package.nix
index 9951083bc31f91159d7f3fec606e851a6eb42ea0..0a656de2eb71f0ab9527a296c84f6715eaa2412e 100644
--- a/pkgs/by-name/op/open-brush/package.nix
+++ b/pkgs/by-name/op/open-brush/package.nix
@@ -32,12 +32,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "open-brush";
-  version = "2.34.0";
+  version = "2.35.0";
 
   # source build is not worth it for unity based projects
   src = fetchzip {
     url = "https://github.com/icosa-foundation/open-brush/releases/download/${finalAttrs.version}/OpenBrush_Linux_${finalAttrs.version}.zip";
-    hash = "sha256-CXKsOOaCZItDn1Q3TGTyvZZuFTCFXN0Bqpci1nN9JnY=";
+    hash = "sha256-kNLEVfhwadnAECZg1DMJJc+IPtCm2yiDJfMJ5mZntzw=";
   };
 
   strictDeps = true;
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

No changes.

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `open-brush`
