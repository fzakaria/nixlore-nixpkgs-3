From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] nest-cli: 12.0.15 -> 12.1.0
Date: Wed, 30 Dec 2026 10:23:14 +0000
Message-ID: <609370.c8217792563@nixpkgs.nixlore.dev>
In-Reply-To: <609370@nixpkgs.nixlore.dev>
References: <609370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609370#issuecomment-8217792563
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#609370](https://github.com/NixOS/nixpkgs/pull/609370)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52728923222/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 6e65a39a614a3922113c755e8766df515a21a77f → 6e65a39a614a3922113c755e8766df515a21a77f\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 6e65a39a614a3922113c755e8766df515a21a77f --head 6e65a39a614a3922113c755e8766df515a21a77f --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/ne/nest-cli/package.nix b/pkgs/by-name/ne/nest-cli/package.nix
index 64ab45832f7457a8a965674f5f85168095487c71..c7e83a3e489b20d790afb470ca3705e56c9dcf45 100644
--- a/pkgs/by-name/ne/nest-cli/package.nix
+++ b/pkgs/by-name/ne/nest-cli/package.nix
@@ -9,16 +9,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "nest-cli";
-  version = "12.0.15";
+  version = "12.1.0";
 
   src = fetchFromGitHub {
     owner = "nestjs";
     repo = "nest-cli";
     tag = finalAttrs.version;
-    hash = "sha256-y8cC8ytRUCXHWa0f2aQShtSG63IVome2i3H2ZmwXzKQ=";
+    hash = "sha256-9y+OXC8aQEhlTO1Zyr2qkZ0YoYkT92f+3m3c+EuNz+s=";
   };
 
-  npmDepsHash = "sha256-8t4eoJ1HEOCMO2/cYsbz0f1mKGOtvYfhfE/hp9OVrzw=";
+  npmDepsHash = "sha256-g3Jy9wM5EBzUqW6SCPq4XmGkScxnoZsYxPr8Nnd11/U=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   env = {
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
- `nest-cli`

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `nest-cli`
