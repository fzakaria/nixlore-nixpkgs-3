From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nfs-utils package nfsiostat is broken
Date: Wed, 17 Oct 2018 00:48:36 +0000
Message-ID: <48599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48599
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `nfsiostat` command is a Python script that has not had its `python` interpreter remapped to the Nix store path. It still shows `#!/usr/bin/python` as its hashbang.

Running it results in:

```
zsh: /run/current-system/sw/bin/nfsiostat: bad interpreter: /usr/bin/python: no such file or directory
```

### Steps to reproduce

Install `nfs-utils` package and run `nfsiostat`.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.6, Form Bay ML, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48599
