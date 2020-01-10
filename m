From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/tests: Fix module tests
Date: Fri, 10 Jan 2020 15:07:39 +0000
Message-ID: <77445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77445
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix the broken test in https://github.com/NixOS/nixpkgs/pull/77416

Apparently hydra uses `nix-build lib/tests/release.nix` to run all
tests, where IFD isn't allowed. Fortunately we can get around this with
builtins.toFile, which doesn't require IFD, but still can test the
properties we want.

Ping @LnL7

###### Things done

- [x] Ran `nix-build lib/tests/release.nix`
- [x] Ran the same command after `git revert` e0ea5f4d9ba5d8553fcadde487b57e6dbd1ff746 (the fix for the broken tests) and it fails

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77445
base-commit: ddc83e68ccf088a99d1ac4f07feee6fdcd593418
