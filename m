From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[bisected]_Locale_broken_with_nixpkgs_on_Fedora_{29=E2=80=A631}?=
Date: Mon, 29 Apr 2019 11:01:47 +0000
Message-ID: <60414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60414
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Affected package: *mutt*.
The affected system is nixpkgs on Fedora 29 (Linux 5.0.9-200.fc29.x86_64).

The problem manifests itself by Mutt not displaying properly encoded
UTF-8 text.

Bisection identifies this commit as the culprit:

    $ git bisect good
    d966f31f23b5cb37c0e6bd8553f8503c0465f205 is the first bad commit
    commit d966f31f23b5cb37c0e6bd8553f8503c0465f205
    Author: Jörg Thalheim <joerg@thalheim.io>
    Date:   Tue Jan 22 22:08:44 2019 +0000

        glibc: add support for C.utf-8

    :040000 040000 99a9210dc0a37d097ca21f065780a715ba23c82a cf56ff55d0098e818517560fd85a51ab311187a5 Mpkgs

Mutt up to that point handles UTF-8 just fine.

### Steps to reproduce

Install mutt via nix-env and run it in xterm under en_US.utf8 locale.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

    - system: `"x86_64-linux"`
    - host os: `Linux 5.0.5-200.fc29.x86_64, Fedora, 29 (Twenty Nine)`
    - multi-user?: `no`
    - sandbox: `no`
    - version: `nix-env (Nix) 2.1.3`
    - channels(philipp): `"nixpkgs-18.09.1594.1a4498d1328"`
    - nixpkgs: `/home/philipp/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60414
