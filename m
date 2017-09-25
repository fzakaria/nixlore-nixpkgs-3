From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Error_updating_nix_store_on_NFS:_removing_extended_attribute_?= =?utf-8?q?=E2=80=98system.nfs4=5Facl=E2=80=99?=
Date: Mon, 25 Sep 2017 14:46:27 +0000
Message-ID: <29778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29778
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Was about to update my nix-store a Fedora 25 workstation:

    $ nix-channel --update
    downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixpkgs/nixpkgs-18.03pre116369.14cbeaa892/nixexprs.tar.xz’...
    downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixpkgs/nixpkgs-18.03pre116369.14cbeaa892/nixexprs.tar.xz’... [8991/9145 KiB, 640.3 KiB/s]
    $ nix-env -u
    error: removing extended attribute ‘system.nfs4_acl’ from ‘/nix/store/ijxblasjbl4l53gd3cg3q49ci8nh6wj1-env-manifest.nix’: Input/output error

This used to work for years.

The store is located on an NFSv4 mount served over network. Its location is
``~/.nix-store``, bind-mounted at login to ``/nix``.

### Steps to reproduce

    # set up nix and nixpkgs; then
    $ nix-channel --update
    $ nix-env -u

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

    $ uname -a
    Linux drift.m.i2n 4.12.11-200.fc25.x86_64 #1 SMP Fri Sep 8 11:44:51 UTC 2017 x86_64 x86_64 x86_64 GNU/Linux

* Nix version: (run `nix-env --version`)

    $ nix-env --version
    nix-env (Nix) 1.11.14

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

    $ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
    "18.03pre114739.d0d905668c"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

Does not apply: Not NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29778
