From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pyopenssl: 0.15.1 -> 16.0.0
Date: Wed, 10 Aug 2016 18:30:18 +0000
Message-ID: <17641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17641
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

certbot fails with this log:

```
======================================================================
ERROR: test_valid_true (certbot.tests.crypto_util_test.ValidPrivkeyTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-certbot-0.6.0.drv-0/certbot-v0.6.0-src/certbot/tests/crypto_util_test.py", line 162, in test_valid_true
    self.assertTrue(self._call(RSA256_KEY))
  File "/tmp/nix-build-certbot-0.6.0.drv-0/certbot-v0.6.0-src/certbot/tests/crypto_util_test.py", line 159, in _call
    return valid_privkey(privkey)
  File "/tmp/nix-build-certbot-0.6.0.drv-0/certbot-v0.6.0-src/certbot/crypto_util.py", line 200, in valid_privkey
    OpenSSL.crypto.FILETYPE_PEM, privkey).check()
  File "/...-python2.7-pyopenssl-0.15.1/lib/python2.7/site-packages/OpenSSL/crypto.py", line 243, in check
    if _lib.EVP_PKEY_type(self._pkey.type) != _lib.EVP_PKEY_RSA:
AttributeError: '_cffi_backend.CDataGCP' object has no attribute 'type'
```

http://hydra.nixos.org/build/38387037/nixlog/3

This was fixed in pyca/pyopenssl#406 and pyca/pyopenssl@f8b29ba535b6748941e78eb6eaf504095d14bd12
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This will fix the error in certbot.

http://hydra.nixos.org/build/38387037/nixlog/3

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17641
base-commit: 40da4e6ce71f29384dc2adb8e508dc5c05760aa1
