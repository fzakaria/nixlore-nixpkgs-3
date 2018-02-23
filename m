From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchGit does not find private git repo
Date: Fri, 23 Feb 2018 07:03:22 +0000
Message-ID: <35383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35383
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
All permutations to fetch a private git:

`let test = (import (builtins.fetchGit git://github.com/private/private-repo)); in "nixops deploy ${test}";`
`let test = (import (builtins.fetchGit "git://git@github.com/private/private-repo.git")); in "nixops deploy ${test}";`
`let test = (import (builtins.fetchGit git@github.com/private/private-repo)); in "nixops deploy ${test}";`
`let test = (import (builtins.fetchGit git@github.com/private/private-repo.git)); in "nixops deploy ${test}";`
fail with:

```
building Nix...
building the system configuration...
fatal: remote error: 
  Repository not found.
```

### Steps to reproduce

Write function to fetch private git repo using Nix 2.0's fetchGit, then run `nixos-rebuild switch`. 

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.20, NixOS, 18.03pre129076.831ef4756e3 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0pre5968_a6c0b773`
 - channels(root): `"nixos-18.03pre129076.831ef4756e3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35383
