From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ics-query: fix build
Date: Sun, 27 Dec 2026 04:50:31 +0000
Message-ID: <607896.c8112241326@nixpkgs.nixlore.dev>
In-Reply-To: <607896@nixpkgs.nixlore.dev>
References: <607896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607896#issuecomment-8112241326
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#607896](https://github.com/NixOS/nixpkgs/pull/607896)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52057900394/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07 → 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07 --head 16739d25d91dd20d1a4bf76b8b18abf60a5d8a07 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/by-name/ic/ics-query/package.nix b/pkgs/by-name/ic/ics-query/package.nix
index d47acdc631dfd69f6ffc56ebbb575878391fc152..8e0bd290d9672bdc233cade11eb162ab6e60152a 100644
--- a/pkgs/by-name/ic/ics-query/package.nix
+++ b/pkgs/by-name/ic/ics-query/package.nix
@@ -44,6 +44,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "icalendar"
     "click"
+    "python-dateutil"
     "recurring-ical-events"
     "tzdata"
     "tzlocal"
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

❌ → ✅ · 1 package
- `ics-query`

---

---
### `x86_64-linux`

❌ → ✅ · 1 package
- `ics-query`
