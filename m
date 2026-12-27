From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: 1.4.9 -> 1.4.11
Date: Sun, 27 Dec 2026 05:16:06 +0000
Message-ID: <607456.c8112659531@nixpkgs.nixlore.dev>
In-Reply-To: <607456@nixpkgs.nixlore.dev>
References: <607456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607456#issuecomment-8112659531
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#607456](https://github.com/NixOS/nixpkgs/pull/607456)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52058001997/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · ea6266e37f9f1c9e6de614138104681ac7bd69df → ea6266e37f9f1c9e6de614138104681ac7bd69df\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base ea6266e37f9f1c9e6de614138104681ac7bd69df --head ea6266e37f9f1c9e6de614138104681ac7bd69df --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
index 2b98550368e8386e59f70d7365970a4b2c1384aa..683ad92cb3e4f809067f8b569b22c0fe121dbd00 100644
--- a/pkgs/by-name/cl/clementine/package.nix
+++ b/pkgs/by-name/cl/clementine/package.nix
@@ -44,13 +44,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "clementine";
-  version = "1.4.9";
+  version = "1.4.11";
 
   src = fetchFromGitHub {
     owner = "clementine-player";
     repo = "Clementine";
     tag = finalAttrs.version;
-    hash = "sha256-FQfVddvY7lMd8LRq+XhM0OUvvxhDTCmpZVEqiPsMZV8=";
+    hash = "sha256-mleN9xbhzTWFX5msuMJDWrsIdxkoKuuPKCEkPMLoRrM=";
   };
 
   __structuredAttrs = true;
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
- `clementine`

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `clementine`
