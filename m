From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction-plugins.reaction-plugin-ipset: pin to llvmPackages_21
Date: Mon, 28 Dec 2026 17:49:43 +0000
Message-ID: <608584.c8159119027@nixpkgs.nixlore.dev>
In-Reply-To: <608584@nixpkgs.nixlore.dev>
References: <608584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608584#issuecomment-8159119027
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#608584](https://github.com/NixOS/nixpkgs/pull/608584)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52349333446/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · eb0d60f89d103aa3603e98a403f3e3b8d0293896 → eb0d60f89d103aa3603e98a403f3e3b8d0293896\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -p reaction.tests.reaction.basic -p reaction.tests.reaction.firewall -p reaction.tests.reaction.plugins -s aarch64-linux -s x86_64-linux --base eb0d60f89d103aa3603e98a403f3e3b8d0293896 --head eb0d60f89d103aa3603e98a403f3e3b8d0293896 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/re/reaction/plugins/reaction-plugin-ipset.nix b/pkgs/by-name/re/reaction/plugins/reaction-plugin-ipset.nix
index 23ae70ee4f57d7e9515a1b3b01816798f3e4ed60..f03eb64b68281a7d1cde5f7d9926b04b7ea31f75 100644
--- a/pkgs/by-name/re/reaction/plugins/reaction-plugin-ipset.nix
+++ b/pkgs/by-name/re/reaction/plugins/reaction-plugin-ipset.nix
@@ -1,14 +1,19 @@
 {
   ipset,
+  llvmPackages_21,
   pkg-config,
   rustPlatform,
   reaction,
   ...
 }:
+let
+  # bindgen 0.70.1 fails with libclang >= 22 (generates 1-byte opaque structs)
+  llvmPackages = llvmPackages_21;
+in
 reaction.mkReactionPlugin "reaction-plugin-ipset" {
   buildInputs = [ ipset ];
   nativeBuildInputs = [
-    rustPlatform.bindgenHook
+    (rustPlatform.bindgenHook.override { clang = llvmPackages.clang; })
     pkg-config
   ];
 }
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

🚫 → ✅ · 3 packages
- `reaction.tests.reaction.basic`
- `reaction.tests.reaction.firewall`
- `reaction.tests.reaction.plugins`

---

---
### `x86_64-linux`

🚫 → ✅ · 3 packages
- `reaction.tests.reaction.basic`
- `reaction.tests.reaction.firewall`
- `reaction.tests.reaction.plugins`
