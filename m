From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] jaq: 3.2.0 -> 3.3.0
Date: Wed, 30 Dec 2026 10:54:24 +0000
Message-ID: <609381.c8218558372@nixpkgs.nixlore.dev>
In-Reply-To: <609381@nixpkgs.nixlore.dev>
References: <609381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609381#issuecomment-8218558372
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#609381](https://github.com/NixOS/nixpkgs/pull/609381)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52732464108/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · d6021a903496fd74e0ba73acac6c4b73e182e957 → d6021a903496fd74e0ba73acac6c4b73e182e957\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base d6021a903496fd74e0ba73acac6c4b73e182e957 --head d6021a903496fd74e0ba73acac6c4b73e182e957 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/ja/jaq/package.nix b/pkgs/by-name/ja/jaq/package.nix
index c4ddd1e6a628065f5f18663dabeed890da365552..1dbb07c4cd45063bf72e920ccc81d2afbd4c100c 100644
--- a/pkgs/by-name/ja/jaq/package.nix
+++ b/pkgs/by-name/ja/jaq/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jaq";
-  version = "3.2.0";
+  version = "3.3.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "01mf02";
     repo = "jaq";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1WFGrORD70f9cB34p0pwcOHiqMR5DfdccoxANqkibzk=";
+    hash = "sha256-3tz+VPFntftXVU0ltivvPjCm6sfq4dRsLcgJSxyl2bs=";
   };
 
-  cargoHash = "sha256-Fpeu6NX9zRX4rAVN9F/zQJE6FX7DHCiMFImIFlsKYqo=";
+  cargoHash = "sha256-E8+iBBZpxXgkKd8PmdPrV97Uk+vNUOKgFEyc3zJuMcg=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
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

✅ → ✅ · 3 packages
- `jaq.tests.simple`
- `jaq`
- `vscode-extensions.oxc.oxc-vscode`

---

---
### `x86_64-linux`

✅ → ✅ · 3 packages
- `jaq.tests.simple`
- `jaq`
- `vscode-extensions.oxc.oxc-vscode`
