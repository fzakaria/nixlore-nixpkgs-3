From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] mox: 0.0.17 -> 0.0.18
Date: Wed, 30 Dec 2026 09:32:16 +0000
Message-ID: <609351.c8216540780@nixpkgs.nixlore.dev>
In-Reply-To: <609351@nixpkgs.nixlore.dev>
References: <609351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609351#issuecomment-8216540780
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#609351](https://github.com/NixOS/nixpkgs/pull/609351)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52719739127/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · ba1794fcc124c88a3d15ccd26a99f519879f6811 → ba1794fcc124c88a3d15ccd26a99f519879f6811\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base ba1794fcc124c88a3d15ccd26a99f519879f6811 --head ba1794fcc124c88a3d15ccd26a99f519879f6811 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/mo/mox/package.nix b/pkgs/by-name/mo/mox/package.nix
index d4ba9c37b885e1f9ac7368f3c090fb7965d9ac9f..fd13bbf706540b2d93c3e31b2159f58acbbaa70a 100644
--- a/pkgs/by-name/mo/mox/package.nix
+++ b/pkgs/by-name/mo/mox/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mox";
-  version = "0.0.17";
+  version = "0.0.18";
 
   src = fetchFromGitHub {
     owner = "mjl-";
     repo = "mox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9zStO4bxiPUtL7e6h1Z/yDDALgYcIGI0CGoOQUok8Vc=";
+    hash = "sha256-cRQ0Rvn8OrhiRRfJhDjwFUR0Z6SClu+rDxu1HBue/SM=";
   };
 
   # set the version during buildtime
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
- `mox`

---

---
### `x86_64-linux`

✅ → ✅ · 1 package
- `mox`
