From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python buildPythonPackage: check and run correct test command
Date: Mon, 14 Dec 2015 18:28:24 +0000
Message-ID: <11715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11715
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default command for running tests is `python setup.py test`.  Many
packages use a test runner that needs to be invoked, e.g. `nosetests` or
`py.test`. It would be nice if `buildPythonPackage` automatically
determines which command to run.

We can check in the `buildInputs` whether `nose` or `pytest` is
included, and if so, do either 1) or 2)
1. Run the appropriate command, `nosetests` or `py.test`.
2. Apply a patch to enable `python setup.py test`. For
   [py.test](http://pytest.org/latest/goodpractises.html#integrating-with-
   setuptools-python-setup-py-test-pytest-runner) and
   [nose](http://nose.readthedocs.org/en/latest/api/commands.html)

Option 2) could get complicated/messy and therefore I'm in favor of
option 1).

This commit implements option 1.

---

Reference to #1819 

---

Furthermore, comments in buildPythonPackage are moved out of the arguments, and explicit calls to the test runners that are not necessary anymore are removed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11715
base-commit: f4756c5e73883639d63cea51c8895fb1ff8530d8
