From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kitty fails to install on macOS (Catalina)
Date: Fri, 29 Nov 2019 21:51:32 +0000
Message-ID: <74690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74690
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On `HEAD` of `master` branch Kitty does not successfully install on macOS Catalina. Here's the output:

```
these derivations will be built:
  /nix/store/8iiip9nq2282pg76l0qiqps3xyf521q9-kitty-0.15.0.drv
building '/nix/store/8iiip9nq2282pg76l0qiqps3xyf521q9-kitty-0.15.0.drv'...
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
unpacking sources
unpacking source archive /nix/store/i754h0cy9yh3d619s5xwa29qnh7sayps-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/update-on-ubuntu
patching sources
applying patch /nix/store/am9rmx3x6j85gfmpg4dax49b4d2r85xk-fix-paths.patch
patching file kitty/desktop.c
Hunk #1 succeeded at 30 with fuzz 1.
patching file docs/Makefile
applying patch /nix/store/zy23dcc16cs31387f6gv5v9v4xykx440-no-lto.patch
patching file setup.py
Hunk #1 succeeded at 239 (offset 6 lines).
applying patch /nix/store/6iw0h3pv6q2jbzz78vf7b9s9d9ib392x-no-werror.patch
patching file setup.py
Hunk #1 FAILED at 212.
1 out of 1 hunk FAILED -- saving rejects to file setup.py.rej
builder for '/nix/store/8iiip9nq2282pg76l0qiqps3xyf521q9-kitty-0.15.0.drv' failed with exit code 1
error: build of '/nix/store/8iiip9nq2282pg76l0qiqps3xyf521q9-kitty-0.15.0.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:
```
nix-build https://github.com/nixos/nixpkgs/tarball/master -A kitty
```

**Expected behavior**
Kitty install successfully.

**Additional context**
Using `git bisect` is seems the commit that caused the issue is d1cf282:
```bash
git clone https://github.com/NixOS/nixpkgs.git
cd nixpkgs
git bisect start
git bisect bad HEAD
git bisect good release-19.09
git bisect run nix-build ./ -A kitty
```

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.0.0, macOS 10.15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(malo): `"nixpkgs-19.09pre193974.1be338cd48f, unstable-20.03pre203371.3fb4e09812b"`
 - channels(root): `"nixpkgs-19.09pre193379.25757b66e18"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- kitty
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74690
