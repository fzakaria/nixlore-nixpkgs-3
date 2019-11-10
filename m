From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.qrcode: Fix "No module named pkg_resources" error
Date: Sun, 10 Nov 2019 13:24:24 +0000
Message-ID: <73159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73159
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Right now qr will throw:
```
Traceback (most recent call last):
  File "/nix/store/1avr62jc76yjcsm6v0960mffxl7972a4-python2.7-qrcode-6.1/bin/.qr-wrapped", line 11, in <module>
    sys.exit(main())
  File "/nix/store/1avr62jc76yjcsm6v0960mffxl7972a4-python2.7-qrcode-6.1/lib/python2.7/site-packages/qrcode/console_scripts.py", line 36, in main
    from pkg_resources import get_distribution
ImportError: No module named pkg_resources
```
This fixes this by adding the setup-tools dependency.

###### Things done

- [x] Tested build and execution on x86_64_linux
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73159
base-commit: 04d63387a4ddb67b75f3fb853175c1d2322614e4
