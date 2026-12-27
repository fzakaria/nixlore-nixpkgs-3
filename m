From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alps: 1.4.2 -> 1.5.5
Date: Sun, 27 Dec 2026 04:52:20 +0000
Message-ID: <607911.c8112270754@nixpkgs.nixlore.dev>
In-Reply-To: <607911@nixpkgs.nixlore.dev>
References: <607911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607911#issuecomment-8112270754
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227045220.NS7WivZP5HfRhbeG2HcW2qzirAIkIVjeCG4osazPAV0@z>

## :x: `npb` result for [#607911](https://github.com/NixOS/nixpkgs/pull/607911)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52057840383/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 3bc3df814c42f154bed374d5404ce8aef0ba1917 → 3bc3df814c42f154bed374d5404ce8aef0ba1917\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 3bc3df814c42f154bed374d5404ce8aef0ba1917 --head 3bc3df814c42f154bed374d5404ce8aef0ba1917 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/al/alps/package.nix b/pkgs/by-name/al/alps/package.nix
index 8a7fc94b0a808d2dc1684494a94d6c3250974fdd..2097c57f2c3eb19eb8c1e5723056b99b58d8b4da 100644
--- a/pkgs/by-name/al/alps/package.nix
+++ b/pkgs/by-name/al/alps/package.nix
@@ -9,14 +9,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "alps";
-  version = "1.4.2";
+  version = "1.5.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "migadu";
     repo = "alps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LQlujdU6mJA7y5wqYKX2s8KTul/PPagCWmLtuT81HbM=";
+    hash = "sha256-5GsSy89+dpFdqhPPC739llVZoypliPCsYOkXk58wRrk=";
   };
 
   postPatch = ''
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     cp -r ${finalAttrs.passthru.frontend} frontend/dist
   '';
 
-  vendorHash = "sha256-vsqTMmk9ErLHa0JoiowOtKDjoGMHV3OJnVEE5FQzaAI=";
+  vendorHash = "sha256-7SoaHOqs1dh6Dd4OEH2XA2qPytfY8czFJX152EljW0I=";
 
   subPackages = [ "cmd/alps" ];
 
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

✅ → 🚫 · 2 packages
- `alps.tests.alps`
- `alps`

---

---
### `x86_64-linux`

✅ → 🚫 · 2 packages
- `alps.tests.alps`
- `alps`
