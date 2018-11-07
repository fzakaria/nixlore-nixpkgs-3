From: "ilius" <ilius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtbase: qmake binary is not linked to ~/.nix-profile/bin/
Date: Wed, 07 Nov 2018 01:13:15 +0000
Message-ID: <49847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49847
X-GitHub-Login: ilius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I was trying to find a way to *install qmake*, until I found these files are already on my /nix

    /nix/store/860cxjhccavbcj64xxyaiansmqh8d3fq-qtbase-5.11.1-dev/bin/qmake
    /nix/store/91zq4cljlm8nbmrlryhxxccbbzj2a525-qtbase-5.11.1-dev/bin/qmake

But none of them is linked to ~/.nix-profile/bin/

    $ ls ~/.nix-profile/bin/qmake*
    ls: cannot access '/home/s/.nix-profile/bin/qmake*': No such file or directory

### Steps to reproduce

Run `nix-shell -p qt5.qtbase` or `nix-env -i qtbase`. Then try to run `qmake` or `type qmake`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-20-generic, Linux Mint, 19 (Tara)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(s): `"nixos-18.09.821.4dd9cd3f69e, nixpkgs-19.03pre155263.20c4986c4dd"`
 - nixpkgs: `/home/USER/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49847
