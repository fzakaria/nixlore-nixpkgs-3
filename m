From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python doc: update virtualenv section
Date: Tue, 05 Feb 2019 09:20:33 +0000
Message-ID: <55265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55265
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- make it easy to switch python 2/3
- add glibcLocales dep (not sure it is still required after https://github.com/NixOS/nixpkgs/pull/54485
  but manual is also used by users of Nixpkgs versions <19.03)
- use `mkShell`
- use `libffi`, as it is required for Python3 `cryptography` (in my setup it worked with Python2 without this dep)
- set PYTHONPATH. Either this or `source venv/bin/activate` was missing.

Closes https://github.com/NixOS/nixpkgs/pull/46909

cc @FRidh @MelleB

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55265
base-commit: dd5aa1a67db46daf02201b54e83c0d58b89db10f
