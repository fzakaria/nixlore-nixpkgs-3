From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] mailpit: 1.34.1 -> 1.35.1
Date: Wed, 30 Dec 2026 10:06:25 +0000
Message-ID: <609368.c8217375906@nixpkgs.nixlore.dev>
In-Reply-To: <609368@nixpkgs.nixlore.dev>
References: <609368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609368#issuecomment-8217375906
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#609368](https://github.com/NixOS/nixpkgs/pull/609368)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52725164834/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 6e65a39a614a3922113c755e8766df515a21a77f → 6e65a39a614a3922113c755e8766df515a21a77f\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 6e65a39a614a3922113c755e8766df515a21a77f --head 6e65a39a614a3922113c755e8766df515a21a77f --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/ma/mailpit/source.nix b/pkgs/by-name/ma/mailpit/source.nix
index 19768c9287400df74443fd94d94d932fc03270ec..33462e761c441b81df28602b0991706f14514115 100644
--- a/pkgs/by-name/ma/mailpit/source.nix
+++ b/pkgs/by-name/ma/mailpit/source.nix
@@ -1,6 +1,6 @@
 {
-  version = "1.34.1";
-  hash = "sha256-SsocGvF2KAUBk0ZnR2s20ohhDnSLQSFkmzjJCnHSCI8=";
-  npmDepsHash = "sha256-Vq2VFvSRXwqn3WRBKkCZ36xPXx2ry7gsAK1A7aj/fkg=";
-  vendorHash = "sha256-E2WWBqZ9lEtFLsOxbKTpzfPs8W2VVwOHl4YHariIaYs=";
+  version = "1.35.1";
+  hash = "sha256-8IkaBRbas9TnW65zVpZ0eLMH7rrzVCpH316+/e8fFjU=";
+  npmDepsHash = "sha256-4Q6u6w0ZbkaLzqTZ8mdvnOSLxX2t3yslQwUAxXZSpsA=";
+  vendorHash = "sha256-EmTnDGUHRdfDq162epuo4ZjOW32Szbg+0WxR9ArpSyY=";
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

✅ → ✅ · 3 packages
- `mailpit.tests.mailpit`
- `mailpit.tests.version`
- `mailpit`

---

---
### `x86_64-linux`

✅ → ✅ · 3 packages
- `mailpit.tests.mailpit`
- `mailpit.tests.version`
- `mailpit`
