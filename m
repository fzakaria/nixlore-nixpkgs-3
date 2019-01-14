From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quodlibet-full fails to install on nixos-unstable
Date: Mon, 14 Jan 2019 12:27:01 +0000
Message-ID: <53938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53938
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`quodlibet-full` fails to install on `nixos-unstable`. It worked before the recent update. It fails early on in the check phase.

```
running install tests
============================= test session starts ==============================
platform linux -- Python 3.7.2, pytest-3.9.3, py-1.7.0, pluggy-0.8.0
rootdir: /build/quodlibet-4.2.1, inifile: setup.cfg
plugins: xdist-1.24.1, forked-0.2
collected 3035 items / 1 skipped

tests/test___init__.py .....                                             [  0%]
tests/test_appdata_files.py ssss                                         [  0%]
tests/test_browsers___init__.py .........                                [  0%]
tests/test_browsers__base.py ........................................... [  2%]
.......................................................
builder for '/nix/store/rxl4kyd2frj3an3ywwzgmf8v9hg9p1mb-quodlibet-full-4.2.1.drv' failed with exit code 139
```

I'm guessing the fact that I have to build it from source at all is because it also fails everywhere else, so there's no cached build to download.

### Steps to reproduce

Try to install `quodlibet-full` on `nixos-unstable`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.13, NixOS, 19.03.git.626233e (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre166308.626233eee6e"`
 - nixpkgs: `/pkgs/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53938
