From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Biber 2.5 is incompatible with Texlive 2017
Date: Fri, 15 Dec 2017 16:11:52 +0000
Message-ID: <32715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32715
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Nixpkgs's `texlive-2017` contains Biblatex 3.7, which is compatibe with Biber 2.7 only.
See [page 5 of the Biber documentation](http://mirror.hmc.edu/ctan/biblio/biber/documentation/biber.pdf).
Therefore, we need to package Biber in version 2.7.

For cross-reference: #30332

### Steps to reproduce
Install texlive-2017.
```
$ biber main.bcf 
INFO - This is Biber 2.5
INFO - Logfile is 'main.blg'
INFO - Reading 'main.bcf'
ERROR - Error: Found biblatex control file version 3.3, expected version 3.1.
This means that your biber (2.5) and biblatex (3.7) versions are incompatible.
See compat matrix in biblatex or biber PDF documentation.
INFO - ERRORS: 1
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 18.03pre121925.3eccd0b11d1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre122666.afe9649210c"`
 - channels(rschuetz): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32715
