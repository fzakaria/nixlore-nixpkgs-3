From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_Revert_"haskell:_add_nix-specific_fixes_for_various?= =?utf-8?q?_packages_in_stack=E2=80=A6?=
Date: Sat, 18 Feb 2017 18:51:38 +0000
Message-ID: <22950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22950
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…age"

This reverts commit 17c5ca9018619d819c48e25add78f47d7d575611.

This commit causes an evaluation error due to infinite recursion, which can be
tested by running:
```
$ nix-env -f . -qa \* --meta --xml --drv-path --show-trace > /dev/null
```

---

@bennofs Please submit a new pull request when you have corrected this error.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22950
base-commit: 32560d26998fb593d512ac8dce0946486bb299f1
