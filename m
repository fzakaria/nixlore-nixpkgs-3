From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pinentry: add option to enable pinentry-emacs
Date: Wed, 14 Feb 2018 22:02:25 +0000
Message-ID: <34982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34982
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I would like to easily build `pinentry-emacs` and use it as my preferred pinentry program for `gpg-agent`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Note: `nox` test failed due to an issue in `python-gnupg`:
```
======================================================================
ERROR: test_filenames_with_spaces (test_gnupg.GPGTestCase)
Test that filenames with spaces are correctly handled
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/tmp/nix-build-python2.7-python-gnupg-0.4.1.drv-0/python-gnupg-0.4.1/test_gnupg.py", line 758, in test_filenames_with_spaces
    self.do_file_encryption_and_decryption(encfname, decfname)
  File "/tmp/nix-build-python2.7-python-gnupg-0.4.1.drv-0/python-gnupg-0.4.1/test_gnupg.py", line 705, in do_file_encryption_and_decryption
    armor=False, output=encfname)
  File "/tmp/nix-build-python2.7-python-gnupg-0.4.1.drv-0/python-gnupg-0.4.1/gnupg.py", line 1372, in encrypt_file
    raise ValueError('No recipients specified with asymmetric '
ValueError: No recipients specified with asymmetric encryption

----------------------------------------------------------------------
Ran 21 tests in 63.728s
```
I don't believe the failure is related to this change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34982
base-commit: 161253f0e0075163444e17eb1bde77ef4a4c8090
