From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LaTeX fonts not found
Date: Sat, 07 Apr 2018 16:50:25 +0000
Message-ID: <38562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38562
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upgrading to 18.03 broke compilation of a LaTeX publisher template:
```
kpathsea: Running mktexpk --mfmode / --bdpi 600 --mag 0+372/600 --dpi 372 Lato-Italic-T1-TLF--base
omktexpk: don't know how to create bitmap font for Lato-Italic-T1-TLF--base.
mktexpk: perhaps Lato-Italic-T1-TLF--base is missing from the map file.
kpathsea: Appending font creation commands to missfont.log.
```
### Steps to reproduce

The template is available [here](https://www.overleaf.com/latex/templates/template-for-submissions-to-international-journal-of-quantum-chemistry/pfnzxpxtmhyt) I have `texlive.combined.scheme-full` installed globally.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(roberto): `""`
 - channels(root): `"nixos-18.03, nixos-unstable-18.09pre133640.ea145b68a01"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38562
