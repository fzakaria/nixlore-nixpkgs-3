From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: 0.67.1 -> 0.67.2
Date: Wed, 30 Dec 2026 06:53:45 +0000
Message-ID: <609055.c8212855133@nixpkgs.nixlore.dev>
In-Reply-To: <609055@nixpkgs.nixlore.dev>
References: <609055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609055#issuecomment-8212855133
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#609055](https://github.com/NixOS/nixpkgs/pull/609055)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52690932159/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 8e618f2327b708a28e74dd064c20abcdd21f3533 → 8e618f2327b708a28e74dd064c20abcdd21f3533\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 8e618f2327b708a28e74dd064c20abcdd21f3533 --head 8e618f2327b708a28e74dd064c20abcdd21f3533 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index 67be9e9ab0ed28c4e3093d279a250758e454fbf7..f2bb0468ba333f56ec9342abee40e6cc33fbaf9d 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -15,7 +15,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dprint";
-  version = "0.67.1";
+  version = "0.67.2";
   __structuredAttrs = true;
 
   # Prefer repository rather than crate here
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "dprint";
     repo = "dprint";
     tag = finalAttrs.version;
-    hash = "sha256-qM4lj+0qh6o80TKNxnPfwf3eFsfPVW0Lz01kza/ThKU=";
+    hash = "sha256-2P2lJFft/QFu1dLp596vgYphTVOumRDFObxr5lvugMM=";
   };
 
-  cargoHash = "sha256-UJSjER/1ySptDHXtSm8Ycu7z8qqF5wfn3xEKH4Npuxo=";
+  cargoHash = "sha256-s3JGLiT6qxII8hkRO4lWPqolqUazdfKbpMd6mGpJEeI=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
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

✅ → ✅ · 15 packages
- `dprint-plugins.dprint-plugin-biome`
- `dprint-plugins.dprint-plugin-dockerfile`
- `dprint-plugins.dprint-plugin-json`
- `dprint-plugins.dprint-plugin-jupyter`
- `dprint-plugins.dprint-plugin-mago`
- `dprint-plugins.dprint-plugin-markdown`
- `dprint-plugins.dprint-plugin-oxc`
- `dprint-plugins.dprint-plugin-ruff`
- `dprint-plugins.dprint-plugin-toml`
- `dprint-plugins.dprint-plugin-typescript`
- `dprint-plugins.g-plane-malva`
- `dprint-plugins.g-plane-markup_fmt`
- `dprint-plugins.g-plane-pretty_graphql`
- `dprint-plugins.g-plane-pretty_yaml`
- `dprint`

---

---
### `x86_64-linux`

✅ → ✅ · 15 packages
- `dprint-plugins.dprint-plugin-biome`
- `dprint-plugins.dprint-plugin-dockerfile`
- `dprint-plugins.dprint-plugin-json`
- `dprint-plugins.dprint-plugin-jupyter`
- `dprint-plugins.dprint-plugin-mago`
- `dprint-plugins.dprint-plugin-markdown`
- `dprint-plugins.dprint-plugin-oxc`
- `dprint-plugins.dprint-plugin-ruff`
- `dprint-plugins.dprint-plugin-toml`
- `dprint-plugins.dprint-plugin-typescript`
- `dprint-plugins.g-plane-malva`
- `dprint-plugins.g-plane-markup_fmt`
- `dprint-plugins.g-plane-pretty_graphql`
- `dprint-plugins.g-plane-pretty_yaml`
- `dprint`
