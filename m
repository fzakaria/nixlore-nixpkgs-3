From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python distutils needs patching for `bdist_rpm` to work
Date: Tue, 14 Apr 2020 09:16:15 +0000
Message-ID: <85204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85204
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to create an RPM package from a python package using:
```bash
python setup.py bdist_rpm
```
the command fails with:
```
rpm -bb --define __python python3 --define _topdir python-project/build/bdist.linux-x86_64/rpm --clean build/bdist.linux-x86_64/rpm/SPECS/python-project.spec
rpm: -bb: unknown option
error: command 'rpm' failed with exit status 1
```
While I'm aware that building RPMs is not exactly a normal use-case for nixpkgs, I'd still like to know if we can fix this. It seems that we would need to patch distutils so it will find the `rpmbuild` command, which it tries to locate in `/usr/bin`. See also: https://stackoverflow.com/a/61089631/3139711

**To Reproduce**
Steps to reproduce the behavior:
1. Clone any python-project
2. Try to run `python setup.py bdist_rpm` in the project

**Expected behavior**
The command should produce an RPM.

**Notify maintainers**
@FRidh 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.15, NixOS, 20.03beta1155.29eddfc36d7 (Markhor)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85204
