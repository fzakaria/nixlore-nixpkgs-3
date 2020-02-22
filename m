From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nesting.clone is broken on non-x86_64
Date: Sat, 22 Feb 2020 15:22:18 +0000
Message-ID: <80806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80806
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The NixOS option `nesting.clone` is broken on non-x86_64 systems.
The problem is the `/run/current-system/fine-tune/child-1/bin/switch-to-configuration` script has shebang pointing to a x86_perl interpreter, regardless of the parent.

**To Reproduce**
Steps to reproduce the behavior:
1. `$ nix-build -A pkgsi686Linux.nixosTests.nesting`

**Expected behavior**
The script should have a shebang containing the right interpreter for the system.

**Additional context**
I think this has been broken since the beginning of NixOS.

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
- nixos/modules/system/activation/top-level.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80806
