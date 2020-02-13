From: "Ailrun" <Ailrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build lean 3.4.2
Date: Thu, 13 Feb 2020 17:30:19 +0000
Message-ID: <80034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80034
X-GitHub-Login: Ailrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It is not able to build `lean` 3.4.2 with
```
/build/source/library/init/meta/tactic.lean: parsing at line 1263terminate called after throwing an instance of 'lean::exception'
  what():  vm check failed: is_composite(o) (possibly due to incorrect axioms, or sorry)
```

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.lean`

**Expected behavior**
Successfully build `lean`

**Additional context**
It looks like there is a build issue with `lean` 3.4.2 (https://github.com/leanprover/lean/issues/2006, https://github.com/leanprover-community/lean/issues/62, https://github.com/leanprover-community/lean/issues/77). It would be better to update `lean` to version 3.5.1 from https://github.com/leanprover-community/lean.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.18-1-MANJARO, Manjaro Linux, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(jjc93): `"nixpkgs-20.03pre211462.0c960262d15"`
 - nixpkgs: `/home/jjc93/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80034
