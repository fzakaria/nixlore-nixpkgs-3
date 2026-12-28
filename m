From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gitcs: 1.2.2 -> 1.3.0
Date: Mon, 28 Dec 2026 06:14:14 +0000
Message-ID: <607923.c8141222176@nixpkgs.nixlore.dev>
In-Reply-To: <607923@nixpkgs.nixlore.dev>
References: <607923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607923#issuecomment-8141222176
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#607923](https://github.com/NixOS/nixpkgs/pull/607923)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52236101894/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · bac01d3508a1675e5962a6b5d05312901173af82 → bac01d3508a1675e5962a6b5d05312901173af82\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base bac01d3508a1675e5962a6b5d05312901173af82 --head bac01d3508a1675e5962a6b5d05312901173af82 --patch /dev/stdin <<'PATCH'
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
