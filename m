From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0-unstable-2026-11-04 -> 2.0.0-unstable-2026-12-21
Date: Sun, 27 Dec 2026 05:49:40 +0000
Message-ID: <597592.c8113209408@nixpkgs.nixlore.dev>
In-Reply-To: <597592@nixpkgs.nixlore.dev>
References: <597592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597592#issuecomment-8113209408
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#597592](https://github.com/NixOS/nixpkgs/pull/597592)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52063643335/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07 → 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07 --head 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/si/sioyek/package.nix b/pkgs/by-name/si/sioyek/package.nix
index 434849ecfe83a78eca82514fdfa5d17ddef9a4ad..a4385df2cf1702990f0794fa24d85fad882a6c66 100644
--- a/pkgs/by-name/si/sioyek/package.nix
+++ b/pkgs/by-name/si/sioyek/package.nix
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sioyek";
-  version = "2.0.0-unstable-2026-11-04";
+  version = "2.0.0-unstable-2026-12-21";
 
   src = fetchFromGitHub {
     owner = "ahrm";
     repo = "sioyek";
-    rev = "1e2f8037353724a83ccb10a697e28e295383e017";
-    hash = "sha256-wfV4Mwpj1WE00UMTE+8OzVTf3IwF5+ReM4NlBbsy5Ec=";
+    rev = "2f4645da091c99f3decc7563e4fea6c495ea5aeb";
+    hash = "sha256-99IWB4IZ46rs8TJm5DmLP1QWKGCbFAOHAEzD2BS/ZC0=";
   };
 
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
- `sioyek`

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `sioyek`
