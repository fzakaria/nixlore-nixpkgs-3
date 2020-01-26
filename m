From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mercurial is packaged only as a application
Date: Sun, 26 Jan 2020 06:56:48 +0000
Message-ID: <78509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78509
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Mercurial is currently only packaged using buildPythonApplication, not buildPythonPackage. This prevents loading mercurial as a module inside python

**To Reproduce**
Steps to reproduce the behavior:
1. Create a python derivation:
```
pkgs.python2.withPackages (ps : [ pkgs.mercurial ])
```
2. Run python and try to import mercurial:
```
python -c "import mercurial"
```
**Expected behavior**
No error message because mercurial is imported successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78509
