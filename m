From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.lib.cleanSourceFilter doesn't clean .git file (for sub-modules)
Date: Tue, 14 Aug 2018 13:56:45 +0000
Message-ID: <45027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45027
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A Git submodule is a directory that also contains a `.git` *file* (not a directory). This may contain something like:

```
gitdir: ../../.git/modules/comparable-key
```

`pkgs.lib.cleanSourceFilter` only looks for `.git` directories, and won't clean this. However, Hydra Git checkouts will clean this.

I think `cleanSourceFilter` should remove `.git` nodes, directories or regular files.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45027
