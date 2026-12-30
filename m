From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest-cli: 12.0.15 -> 12.1.0
Date: Wed, 30 Dec 2026 09:22:49 +0000
Message-ID: <605984.c8216312380@nixpkgs.nixlore.dev>
In-Reply-To: <605984@nixpkgs.nixlore.dev>
References: <605984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605984#issuecomment-8216312380
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#605984](https://github.com/NixOS/nixpkgs/pull/605984)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52718196918/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 2dd056a8f31f0e0197f2d7472b9b35ba1abf1a89 → 2dd056a8f31f0e0197f2d7472b9b35ba1abf1a89\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 2dd056a8f31f0e0197f2d7472b9b35ba1abf1a89 --head 2dd056a8f31f0e0197f2d7472b9b35ba1abf1a89 --patch /dev/stdin <<'PATCH'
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
