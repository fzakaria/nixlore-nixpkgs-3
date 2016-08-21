From: "michaelmesser" <michaelmesser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Install of python3.5-jupyter-1.0.0 fails on mac
Date: Sun, 21 Aug 2016 19:50:29 +0000
Message-ID: <17902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17902
X-GitHub-Login: michaelmesser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
### Steps to reproduce
```
$ nix-env -i python3.5-jupyter-1.0.0
...
/nix/store/pcbrnz1waa12djyk34dpgxs9vqaysr1g-gnused-4.2.2/bin/sed \
        -e 's|[@]PYTHON[@]|/nix/store/52v8vzjgbkz32pbdl4bmdxs35261ly55-python3-3.5.2/bin/python3|g' \
        -e 's|[@]G_TEST_SRCDIR[@]|/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4|g' \
        -e 's|[@]G_TEST_BUILDDIR[@]|/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4|g' \
        test/TestSuitePythonService.service.in > test/TestSuitePythonService.service
/nix/store/pcbrnz1waa12djyk34dpgxs9vqaysr1g-gnused-4.2.2/bin/sed \
        -e 's|[@]PYTHON[@]|/nix/store/52v8vzjgbkz32pbdl4bmdxs35261ly55-python3-3.5.2/bin/python3|g' \
        -e 's|[@]G_TEST_SRCDIR[@]|/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4|g' \
        -e 's|[@]G_TEST_BUILDDIR[@]|/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4|g' \
        test/tmp-session-bus.conf.in > test/tmp-session-bus.conf
make[1]: Leaving directory '/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4'
running tests
check flags: SHELL=/nix/store/716mpwxqg1n49h34ayc8axx591sw88cm-bash-4.3-p42/bin/bash
make  check-TESTS check-local
make[1]: Entering directory '/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4'
make[2]: Entering directory '/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4'
SKIP: test/test-client.py
SKIP: test/test-p2p.py
SKIP: test/test-signals.py
PASS: test/test-standalone.py
PASS: test/test-unusable-main-loop.py
PASS: test/test-exception-py3.py
SKIP: test/run-test.sh
FAIL: test/test-import-repeatedly
=========================================
   dbus-python 1.2.4: ./test-suite.log
=========================================

# TOTAL: 8
# PASS:  3
# SKIP:  4
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

SKIP: test/test-client
======================

SKIP test/test-client.py (exit status: 77)

SKIP: test/test-p2p
===================

SKIP test/test-p2p.py (exit status: 77)

SKIP: test/test-signals
=======================

SKIP test/test-signals.py (exit status: 77)

SKIP: test/run-test
===================

DBUS_TOP_SRCDIR=/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4
DBUS_TOP_BUILDDIR=/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4
PYTHONPATH=/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4:/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4/test:/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4/.libs:/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4/test/.libs
PYTHON=/nix/store/52v8vzjgbkz32pbdl4bmdxs35261ly55-python3-3.5.2/bin/python3
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: No module named 'gi'
could not import python-gi
SKIP test/run-test.sh (exit status: 77)

FAIL: test/test-import-repeatedly
=================================

FAIL test/test-import-repeatedly (exit status: 137)

============================================================================
Testsuite summary for dbus-python 1.2.4
============================================================================
# TOTAL: 8
# PASS:  3
# SKIP:  4
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log
Please report to http://bugs.freedesktop.org/enter_bug.cgi?product=dbus&component=python
============================================================================
make[2]: *** [Makefile:1689: test-suite.log] Error 1
make[2]: Leaving directory '/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4'
make[1]: *** [Makefile:1797: check-TESTS] Error 2
make[1]: Leaving directory '/private/var/folders/_m/1h8dd_fd3dx3qvtq87_c4q480000gn/T/nix-build-dbus-python-1.2.4.drv-0/dbus-python-1.2.4'
make: *** [Makefile:2017: check-am] Error 2
builder for ‘/nix/store/91rrnljlbdrw9kgvh1c5vfsk10kys7rk-dbus-python-1.2.4.drv’ failed with exit code 2
building path(s) ‘/nix/store/cgsm9yga4fvhzxnqga7igxmpvx0c0cs9-entrypoints-0.2.1-py2.py3-none-any.whl’
cannot build derivation ‘/nix/store/wqj5rr4cndlq1sndkh27nac98lv7wj76-python3.5-PyQt-x11-gpl-4.11.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6vxnsd1c6js5jw18j6iwpk9wry9pydid-python3.5-qtconsole-4.2.1.drv’: 1 dependencies couldn't be built
killing process 18092
cannot build derivation ‘/nix/store/4nj5sjq9bx2hvgnibj3lg1m6g77rjnd5-python3.5-jupyter-1.0.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/4nj5sjq9bx2hvgnibj3lg1m6g77rjnd5-python3.5-jupyter-1.0.0.drv’ failed
```
## Technical details
- System: OS X 10.11.6
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre88706.b8e215f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17902
