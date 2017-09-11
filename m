From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.4-cffi-1.10.0 fails to install/compile
Date: Mon, 11 Sep 2017 08:59:16 +0000
Message-ID: <29228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29228
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package python3.4-cffi-1.10.0 fails to install either in binary form or from source code.

``` nix
-- Docs: http://doc.pytest.org/en/latest/warnings.html
 25 failed, 1821 passed, 77 skipped, 4 xfailed, 201 warnings in 289.58 seconds =
builder for ‘/nix/store/gxnyzgp156xmdc5cfhdv7m9l9y8rkh07-python3.4-cffi-1.10.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/hxgkjpc9mzfsanmbzgd2063zsg4n1kzg-python3.4-cryptography-2.0.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/g5azsmgl1i77p5zxqr8804prz00l33ml-python3.4-urllib3-1.22.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/3pm3871f9dw7ldmb5qfrikfbdj6zzxin-python3.4-requests-2.18.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zzzrwdsj916hdh3lhggvacgm546qk1nb-python3.4-Sphinx-1.6.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/64gyqzg0knj6i8lyhzqbn7g2i798xq3b-borgbackup-1.0.11.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/h3v4s5cx0217rca7m138jf1hd01d1axr-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jdai4g0nspgc54m1cxhcgbk0sc95nccg-nixos-system-hermes-17.09beta400.0f9cda064d.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jdai4g0nspgc54m1cxhcgbk0sc95nccg-nixos-system-hermes-17.09beta400.0f9cda064d.drv’ failed
```

### Steps to reproduce

1. select channel 17.09
2. have something that depends on `python3.4-cffi` (e.g. `borgbackup`)
3. `nixos-rebuild test --upgrade`
4. see it compiling
5. see it fail

## Technical details

* System: 17.09beta43.0fd7ef61b2 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: 17.09beta400.0f9cda064d
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29228
