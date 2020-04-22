From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Networkd doesn't restart anymore on unit changes in 20.03
Date: Wed, 22 Apr 2020 18:11:47 +0000
Message-ID: <85800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85800
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When you change a networkd option, networkd doesn't pick them up anymore

**To Reproduce**
Change a `networkd` option and see it not getting applied

Bisected to https://github.com/NixOS/nixpkgs/commit/1d61efb7f177

Bug was introduced here: https://github.com/NixOS/nixpkgs/pull/63103/files?file-filters%5B%5D=.nix#diff-7d08c03fc593d925ed022e395579c866R941

It seems to replace `x.source` with `attrName` in `restartTriggers` **however this is a semantic change. restartTriggers should point to derivations, not strings. This breaks  things**

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85800
