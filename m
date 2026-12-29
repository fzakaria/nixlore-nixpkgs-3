From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stencila: disable LTO to avoid build timeouts
Date: Tue, 29 Dec 2026 17:13:31 +0000
Message-ID: <608961.c8193536875@nixpkgs.nixlore.dev>
In-Reply-To: <608961@nixpkgs.nixlore.dev>
References: <608961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608961#issuecomment-8193536875
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#608961](https://github.com/NixOS/nixpkgs/pull/608961)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52559816713/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · b3e6624abfeb3d70eedc1e331b1d35842e24246e → b3e6624abfeb3d70eedc1e331b1d35842e24246e\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base b3e6624abfeb3d70eedc1e331b1d35842e24246e --head b3e6624abfeb3d70eedc1e331b1d35842e24246e --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/st/stencila/package.nix b/pkgs/by-name/st/stencila/package.nix
index 6189658a4de310bfbfcdb555494c65680194dbc2..9c2ae1cc315a790be69d2768bccab8ab55206b76 100644
--- a/pkgs/by-name/st/stencila/package.nix
+++ b/pkgs/by-name/st/stencila/package.nix
@@ -41,6 +41,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--bin=stencila"
   ];
 
+  # Upstream enables thin LTO, whose phase is silent and may exceed build
+  # timeouts. Disabling it showed no measurable runtime difference.
+  env.CARGO_PROFILE_RELEASE_LTO = "false";
+
   nativeBuildInputs = [
     cmake
     pkg-config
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

✅ → ✅ · 2 packages
- `stencila.tests.basic`
- `stencila`

---

---
### `x86_64-linux`

✅ → ✅ · 2 packages
- `stencila.tests.basic`
- `stencila`
