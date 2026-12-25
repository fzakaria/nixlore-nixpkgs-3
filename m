From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: fix build
Date: Fri, 25 Dec 2026 21:33:00 +0000
Message-ID: <607329.c8076925843@nixpkgs.nixlore.dev>
In-Reply-To: <607329@nixpkgs.nixlore.dev>
References: <607329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607329#issuecomment-8076925843
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `npb` result for [#607329](https://github.com/NixOS/nixpkgs/pull/607329)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/51848987670/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 9efb9c0bad05996a6cf65a6f18b11ba437ec4c90 → 9efb9c0bad05996a6cf65a6f18b11ba437ec4c90\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 9efb9c0bad05996a6cf65a6f18b11ba437ec4c90 --head 9efb9c0bad05996a6cf65a6f18b11ba437ec4c90 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/re/reaction/package.nix b/pkgs/by-name/re/reaction/package.nix
index ed1b61058f2dff493485b50dddf3aa0ec6edc5bc..16093ad30bff77b1513b43b02a5bf17d338c0b77 100644
--- a/pkgs/by-name/re/reaction/package.nix
+++ b/pkgs/by-name/re/reaction/package.nix
@@ -52,11 +52,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
-    installManPage $releaseDir/reaction*.1
+    installManPage $releaseDir/build/reaction*.1
     installShellCompletion --cmd reaction \
-      --bash $releaseDir/reaction.bash \
-      --fish $releaseDir/reaction.fish \
-      --zsh $releaseDir/_reaction
+      --bash $releaseDir/build/reaction.bash \
+      --fish $releaseDir/build/reaction.fish \
+      --zsh $releaseDir/build/_reaction
     mkdir -p $out/share/examples
     install -Dm444 config/example* config/README.md $out/share/examples
   '';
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

🚫 → 🚫 · 3 packages
- `reaction.tests.reaction.basic`
- `reaction.tests.reaction.firewall`
- `reaction.tests.reaction.plugins`

❌ → ✅ · 1 package
- `reaction`

---

---
### `x86_64-linux`

🚫 → 🚫 · 3 packages
- `reaction.tests.reaction.basic`
- `reaction.tests.reaction.firewall`
- `reaction.tests.reaction.plugins`

❌ → ✅ · 1 package
- `reaction`
