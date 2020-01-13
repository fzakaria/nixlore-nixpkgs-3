From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.7 venv fails to create a venv
Date: Mon, 13 Jan 2020 12:31:07 +0000
Message-ID: <77614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77614
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

python3.7.5 venv fails to create a venv for me.

**To Reproduce**
```
$ python3 -m venv .
Error: Command '['/tmp/tmp.mLxXFJyvRk/bin/python3.7', '-Im', 'ensurepip', '--upgrade', '--default-pip']' returned non-zero exit status 1.
$ ls
bin  include  lib  lib64  pyvenv.cfg
$ bin/python3.7 -Im ensurepip --upgrade --default-pip
Looking in links: /tmp/tmp4_tf3pzn
Collecting setuptools
Collecting pip
Installing collected packages: setuptools, pip
ERROR: Could not install packages due to an EnvironmentError: [Errno 30] Read-only file system: '/nix/store/k5rdcbcwwpvj7l9f1yvd5mfggcfz16kk-python3-3.7.5/lib/python3.7/site-packages/easy_install.py'
```

**Expected behavior**

A working venv :)

virtualenv does work as expected

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.8, NixOS, 19.09.1806.b047b7315d8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(valodim): `"home-manager-19.09, nixpkgs-19.09.1850.5dc4d071ffe"`
 - channels(root): `"nixos-19.09.1850.5dc4d071ffe"`
 - nixpkgs: `/home/valodim/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python37
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77614
