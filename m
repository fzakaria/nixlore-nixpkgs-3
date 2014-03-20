From: "ttonelli" <ttonelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failing to build gnutls: bind: Address already in use
Date: Thu, 20 Mar 2014 12:36:07 +0000
Message-ID: <1989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1989
X-GitHub-Login: ttonelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to rebuild nix-os using the latest checkout of nixpkgs:

```
nixos-rebuild switch -I nixpkgs=/data/nix/nixpkgs --option extra-binary-caches http://hydra.nixos.org
```

This fails when building gnutls. This is the tail of the log:

```
q=========================================
   GnuTLS 3.1.22: tests/test-suite.log
=========================================

# TOTAL: 71
# PASS:  64
# SKIP:  0
# XFAIL: 0
# FAIL:  7
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: x509self
==============

bind: Address already in use
server: bind failed
Self test `./x509self' finished with 1 errors

FAIL: x509dn
============

bind: Address already in use
server: bind failed
Self test `./x509dn' finished with 1 errors

FAIL: anonself
==============

bind: Address already in use
server: bind failed
Self test `./anonself' finished with 1 errors

FAIL: pskself
=============

bind: Address already in use
server: bind failed
Self test `./pskself' finished with 1 errors

FAIL: dhepskself
================

bind: Address already in use
server: bind failed
Self test `./dhepskself' finished with 1 errors

FAIL: resume
============

bind: Address already in use
server: bind failed
try to resume from db
Self test `./resume' finished with 1 errors

FAIL: openpgpself
=================

bind: Address already in use
server: bind failed
Self test `./openpgpself' finished with 1 errors

============================================================================
Testsuite summary for GnuTLS 3.1.22
============================================================================
# TOTAL: 71
# PASS:  64
# SKIP:  0
# XFAIL: 0
# FAIL:  7
# XPASS: 0
# ERROR: 0
============================================================================
See tests/test-suite.log
Please report to bugs@gnutls.org
============================================================================
make[4]: *** [test-suite.log] Error 1
make[4]: Leaving directory `/tmp/nix-build-gnutls-3.1.22.drv-1/gnutls-3.1.22/tests'
[qmake[3]: *** [check-TESTS] Error 2
make[3]: Leaving directory `/tmp/nix-build-gnutls-3.1.22.drv-1/gnutls-3.1.22/tests'
[qmake[2]: *** [check-am] Error 2
make[2]: Leaving directory `/tmp/nix-build-gnutls-3.1.22.drv-1/gnutls-3.1.22/tests'
[qmake[1]: *** [check-recursive] Error 1
make[1]: Leaving directory `/tmp/nix-build-gnutls-3.1.22.drv-1/gnutls-3.1.22/tests'
[qmake: *** [check-recursive] Error 1
[q[qbuilder for `/nix/store/6x722pqqsk25r1bq0wrb0fg01srd9b7d-gnutls-3.1.22.drv' failed with exit code 2
cannot build derivation `/nix/store/8fml5v972d0nlhslxdmrc1hnzsbglppn-rtmpdump-2.4.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/kzva966als9773sa883dvxqcb639fk49-fuze-1.0.5.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/da6v2m1k1a8hwpn8x1f4bg82jx3c8s7j-system-path.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/0v7rjj5cy6bz24nbgnwdxrw4dkwsmng9-nixos-14.04pre-78e6d01.drv': 1 dependencies couldn't be built
error: build of `/nix/store/0v7rjj5cy6bz24nbgnwdxrw4dkwsmng9-nixos-14.04pre-78e6d01.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1989
