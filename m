From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 787d61d breaks urlwatch
Date: Thu, 01 Dec 2016 22:33:41 +0000
Message-ID: <20846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20846
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Commit 787d61d5c712ef3f63d779d1d88b6b805e827c82 causes `.urlwatch-wrapper` to call itself. Reverting that commit fixes the issue.

### Steps to reproduce

```console
$ nix-shell -p urlwatch --run urlwatch
/nix/store/1j917jw5b0mxj9ps7zm1bkb46a8bs5qi-urlwatch-2.2/bin/.urlwatch-wrapped: line 3: /nix/store/1j917jw5b0mxj9ps7zm1bkb46a8bs5qi-urlwatch-2.2/bin/.urlwatch-wrapped: Argument list too long
```

```console
$ cat /nix/store/1j917jw5b0mxj9ps7zm1bkb46a8bs5qi-urlwatch-2.2/bin/.urlwatch-wrapped
#! /nix/store/28wl3f34vfjpw0y5809bgr6382wqdscf-bash-4.3-p48/bin/bash -e
export PATH=/nix/store/scmw9694pg480pgl96pdwaw5p2bwr4x2-python3-3.5.2/bin:/nix/store/1j917jw5b0mxj9ps7zm1bkb46a8bs5qi-urlwatch-2.2/bin:/nix/store/ik673mvzcx4jnrlf5xzrdwbj414761x8-python3.5-keyring-8.4.1/bin:/nix/store/ly1yh6q0x1iij96902ly94rwdqzlzgpp-python3.5-setuptools-26.1.1/bin${PATH:+:}$PATH
exec -a "$0" /nix/store/1j917jw5b0mxj9ps7zm1bkb46a8bs5qi-urlwatch-2.2/bin/.urlwatch-wrapped "${extraFlagsArray[@]}" "$@"
```

## Technical details

* System: 16.09.git.ece0cea
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: e360c7205f84be180d80b97f3980fb809a951486

---

CC @4z3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20846
