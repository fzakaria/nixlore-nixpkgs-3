From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] gitcs: 1.2.2 -> 1.3.0
Date: Mon, 28 Dec 2026 06:12:13 +0000
Message-ID: <607924.c8141179379@nixpkgs.nixlore.dev>
In-Reply-To: <607924@nixpkgs.nixlore.dev>
References: <607924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607924#issuecomment-8141179379
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#607924](https://github.com/NixOS/nixpkgs/pull/607924)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52236087577/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 1fd7412a45ed1d922dc941f7eeb34f6d0511659f → 1fd7412a45ed1d922dc941f7eeb34f6d0511659f\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 1fd7412a45ed1d922dc941f7eeb34f6d0511659f --head 1fd7412a45ed1d922dc941f7eeb34f6d0511659f --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/gi/gitcs/package.nix b/pkgs/by-name/gi/gitcs/package.nix
index 40a69773084950adc54ddd1573171eff7b6957d0..cdf6cca6dfece42401afa25fbad4f6075b44cf82 100644
--- a/pkgs/by-name/gi/gitcs/package.nix
+++ b/pkgs/by-name/gi/gitcs/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gitcs";
-  version = "1.2.2";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "hrtsegv";
     repo = "gitcs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mRQfW0sY6la8SyO+zDr/HcakDugRShW/Aea9uj6G/gA=";
+    hash = "sha256-f/wiRE7E57LloRQ6WKRspMjFHrM/zWo7AOg6rGtCNZI=";
   };
 
-  vendorHash = "sha256-bG0BaH8yYp8TUiK/7xvghB4T48LcBEvmF1uvY5eYkww=";
+  vendorHash = "sha256-vavujxInIqpY4tq0qtWUZ4ltM2TVyOIWU8MDrg1Tjrw=";
 
   env.CGO_ENABLED = 0;
 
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
- `gitcs`

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `gitcs`
