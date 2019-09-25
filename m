From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Spurious "bash: hash: hashing disabled" when activating virtualenv
Date: Wed, 25 Sep 2019 01:02:36 +0000
Message-ID: <69396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69396
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Whenever activating or deactivating a Python 3.7 virtualenv I get what looks like spurious error messages and exit code 1:

> bash: hash: hashing disabled

**To Reproduce**
Steps to reproduce the behavior:
1. `dir="$(mktemp -d)" && python -m venv "$dir" && . "${dir}/bin/activate"`

**Expected behavior**
There should be no output while activating the virtualenv

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.74, NixOS, 20.03pre193781.d484f2b7fc0 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(username): `""`
 - channels(root): `"nixos-20.03pre193781.d484f2b7fc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
attribute: python37
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69396
