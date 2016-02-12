From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypyPackages: wrapped scripts are missing paths from PYTHONPATH
Date: Fri, 12 Feb 2016 10:18:08 +0000
Message-ID: <12948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12948
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build '<nixpkgs>' -A pypyPackages.docutils
$ result/bin/rst2html.py
Traceback (most recent call last):
  File "/nix/store/ras18nqgcrfqh7rdzwlp0drr1rl5dka8-pypy4.0-docutils-0.12/bin/.rst2html.py-wrapped", line 18, in <module>
    from docutils.core import publish_cmdline, default_description
ImportError: No module named docutils
```
/cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12948
