From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitcs: 1.2.2 -> 1.3.0
Date: Sun, 27 Dec 2026 04:49:38 +0000
Message-ID: <606806.c8112227197@nixpkgs.nixlore.dev>
In-Reply-To: <606806@nixpkgs.nixlore.dev>
References: <606806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606806#issuecomment-8112227197
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#606806](https://github.com/NixOS/nixpkgs/pull/606806)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52058111570/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · ff703c057b1ef065fcd36242b8c6c7f6183858e5 → ff703c057b1ef065fcd36242b8c6c7f6183858e5\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base ff703c057b1ef065fcd36242b8c6c7f6183858e5 --head ff703c057b1ef065fcd36242b8c6c7f6183858e5 --patch /dev/stdin <<'PATCH'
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
