From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib/types: Allow paths as submodule values
Date: Fri, 03 Jan 2020 04:35:16 +0000
Message-ID: <76861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76861
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Because allowing paths as submodule values isn't always backwards compatible, that change from https://github.com/NixOS/nixpkgs/pull/75031 had to be [reverted](https://github.com/NixOS/nixpkgs/commit/c7ade6844f4cb4691ad02065e9395b18b3addcda).

This restores that behavior but also fixes the backwards incompatibility in nixpkgs and adds a release note about it.

Ping @roberth @danbst @grahamc 

###### Things done

- [x] Updated docs with this change
- [x] Ran `lib/tests/modules.sh` successfully (again, the revert actually broke a test for this very thing in there)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76861
base-commit: 5934692d6ace01ac304e13d1dedd174b0e78970f
