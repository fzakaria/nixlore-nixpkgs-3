From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive-scripts-2016 scripts she bang are not patched: make sandboxed build failed
Date: Fri, 10 Nov 2017 15:08:36 +0000
Message-ID: <31482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31482
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The scripts from ``texlive-scripts-2016`` contained she bangs that are not patched:
```
/nix/store/b91n38zij31kvgggckp2261vkna5lxz1-texlive-scripts-2016/scripts/texlive/rungs.tlu:1:#!/usr/bin/env texlua
/nix/store/b91n38zij31kvgggckp2261vkna5lxz1-texlive-scripts-2016/scripts/texlive/test-tlpdb.tlu:1:#! /usr/bin/env texlua
/nix/store/b91n38zij31kvgggckp2261vkna5lxz1-texlive-scripts-2016/scripts/texlive/texconf.tlu:1:#! /usr/bin/env texlua
/nix/store/b91n38zij31kvgggckp2261vkna5lxz1-texlive-scripts-2016/scripts/texlive/lua/texlive/getopt.tlu:1:#! /usr/bin/env texlua
/nix/store/b91n38zij31kvgggckp2261vkna5lxz1-texlive-scripts-2016/scripts/texlive/lua/texlive/tlpdb.tlu:1:#! /usr/bin/env texlua
```
This makes XeLatex build like defined here (https://github.com/NixOS/nixpkgs/issues/24485#issuecomment-290758573) fails with:
```
[12] (./slides.aux)/nix/store/p5a497xrq431qir8652ajlnkbyigqjyg-texlive-combined-2016/bin/rungs: /nix/store/b91n38zij31kvgggckp2261vkna5lxz1-texlive-scripts-2016/scripts/texlive/rungs.tlu: /usr/bin/env: bad interpreter: No such file or directory
```

### Steps to reproduce

I don't know how to trigger the call of this scripts exactly, but in should fail in any sandboxed environment that call these scripts. 

## Technical details

* System: NixOS: 18.03pre119383.eafd703a63 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre119383.eafd703a63
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31482
