From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Version detection is broken when <nixpkgs> symlinks to a git submodule
Date: Sat, 18 Jan 2020 05:29:37 +0000
Message-ID: <77963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77963
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

nixpkgs looks for its own `.git` to figure out its version. When `<nixpkgs>` points to a symlink to a submodule (in this case `<my etc repo>/nixos/extern/nixpkgs`, the `.git` is along the lines of `gitdir: ../../../.git/modules/nixpkgs`. `git` correctly follows the symlink here; nixpkgs should too.
```
emily@patchouli ~> sudo nixos-rebuild boot
building Nix...
building the system configuration...
error: Not a .git directory: /etc/.git/modules/nixpkgs
```
**To reproduce**
Steps to reproduce the behavior: (untested, just a rough reproduction of the situation I was in)
1. `git init`
2. `mkdir extern`
2. `git submodule add https://github.com/NixOS/nixpkgs etxern/nixpkgs`
3. `ln -s $(pwd)/extern/nixpkgs /etc/nixpkgs`
4. `NIX_PATH=nixpkgs=/etc/nixpkgs nixos-rebuild`

**Expected behaviour**
nixpkgs' version-detection logic should follow the symlink before resolving the directory in `.git`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77963
