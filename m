From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.appthreat-vulnerability-db: 6.7.8 -> 7.0.11
Date: Sun, 27 Dec 2026 04:56:43 +0000
Message-ID: <556786.c8112341708@nixpkgs.nixlore.dev>
In-Reply-To: <556786@nixpkgs.nixlore.dev>
References: <556786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556786#issuecomment-8112341708
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `npb` result for [#556786](https://github.com/NixOS/nixpkgs/pull/556786)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52057986795/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · b132352ce81d4962b0ce2c991f119376b50005f5 → b132352ce81d4962b0ce2c991f119376b50005f5\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base b132352ce81d4962b0ce2c991f119376b50005f5 --head b132352ce81d4962b0ce2c991f119376b50005f5 --patch /dev/stdin <<'PATCH'
diff --git a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
index f10145a767f4c3e96c479a359a8946657d42c0fc..52eee5c53121098f1d1792c2e7e56d7f80b669c2 100644
--- a/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
+++ b/pkgs/development/python-modules/appthreat-vulnerability-db/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "appthreat-vulnerability-db";
-  version = "6.7.8";
+  version = "7.0.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AppThreat";
     repo = "vulnerability-db";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w5TOQOU/b6qRkFlyo7AANYrj2Vnt7/Bwlkkm0xeeSuU=";
+    hash = "sha256-yAxnDqga1b1G6muyZ4DVzQNgTcca03Z7414XCzxX7Rc=";
   };
 
   pythonRelaxDeps = [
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

✅ → ❌ · 1 package
- `python314Packages.ds-analysis-lib`

✅ → 🚫 · 2 packages
- `dep-scan`
- `python314Packages.ds-server-lib`

🚫 → 🚫 · 1 package
- `dep-scan.tests.scan`

✅ → ✅ · 1 package
- `python314Packages.appthreat-vulnerability-db`

---

---
### `x86_64-linux`

✅ → ❌ · 1 package
- `python314Packages.ds-analysis-lib`

✅ → 🚫 · 2 packages
- `dep-scan`
- `python314Packages.ds-server-lib`

🚫 → 🚫 · 1 package
- `dep-scan.tests.scan`

✅ → ✅ · 1 package
- `python314Packages.appthreat-vulnerability-db`
