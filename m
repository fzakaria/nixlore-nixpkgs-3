From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?unreproducible_python3.7_binaries_refer_to_/build/pip-unpacked-?= =?utf-8?q?wheel-=E2=80=8Bj79n=5F99h?=
Date: Sun, 01 Mar 2020 14:18:34 +0000
Message-ID: <81441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81441
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
As can be seen on https://r13y.com, a number of python3.7 packages are unreproducible because the .pyc binaries refer to paths like '/build/pip-unpacked-wheel-​j79n_99h', where `​j79n_99h` appears to be arbitrary.

**To Reproduce**
For example `nix-build -A python37Packages.importlib-resources --check`

**Expected behavior**
Success ;)

**Additional context**
Bisecting shows this problem appears to have been introduced with #78344 /cc @jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81441
