From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mani: 0.35.1 -> 0.36.0
Date: Tue, 29 Dec 2026 03:52:41 +0000
Message-ID: <608603.c8173501961@nixpkgs.nixlore.dev>
In-Reply-To: <608603@nixpkgs.nixlore.dev>
References: <608603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608603#issuecomment-8173501961
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#608603](https://github.com/NixOS/nixpkgs/pull/608603)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52443116186/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · bb79dab4b1b60e3d846f706001db277f66d0c522 → bb79dab4b1b60e3d846f706001db277f66d0c522\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base bb79dab4b1b60e3d846f706001db277f66d0c522 --head bb79dab4b1b60e3d846f706001db277f66d0c522 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/ma/mani/package.nix b/pkgs/by-name/ma/mani/package.nix
index a96929e6983fd46338de3f9584d9457a6083fe62..8ea5b657b4d55d7e24ef6354957a3740004752c7 100644
--- a/pkgs/by-name/ma/mani/package.nix
+++ b/pkgs/by-name/ma/mani/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mani";
-  version = "0.35.1";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "alajmo";
     repo = "mani";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-CnnhaielLlDU0yg7WH4/9nu+aM2/W3rqVi9J17pNCBk=";
+    sha256 = "sha256-Zs3enH6BicArrGWpizlxhAuae3hwmk9vL8vAfDS3n/I=";
   };
 
   vendorHash = "sha256-Cq24FnP59COpBZQZwsSNZvLJZv7u68Cmaj/hhpKiYp4=";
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
- `mani`

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `mani`
