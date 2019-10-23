From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python: import errors namespace packages since setuptools egg/wheel change
Date: Wed, 23 Oct 2019 16:05:32 +0000
Message-ID: <71826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71826
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The way setuptools is installed was changed from egg to wheel in 90be4c2c7875c9487508d95b5c638d97e2903ada. This has caused import errors when importing namespace packages in case of Python 2.

**History**
1. `bootstrapped-pip` has `setuptools` installed from `wheel`.
2. `setuptools` was installed as egg. `buildPythonPackage` would always add this `setuptools`. It *likely* was at the front of `PYTHONPATH` so they would receive the egg version.
3. `buildPythonPackage` was reimplemented as setup hooks. `setuptools` was no longer included during runtime, so users had to add it. When they would add `setuptools` it would be in the front of `PYTHONPATH`, thus they would still receive the egg version.
4. `setuptools` installation method was changed from egg to wheel in 90be4c2c7875c9487508d95b5c638d97e2903ada, causing regressions.

Relevant issues:
- https://github.com/NixOS/nixpkgs/issues/71824: webtest
- https://github.com/NixOS/nixpkgs/pull/71792: twisted
- https://github.com/pypa/setuptools/issues/912: upstream setuptools / namespace packages issue

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71826
