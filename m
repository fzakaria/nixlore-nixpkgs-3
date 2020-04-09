From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Thu, 09 Apr 2020 09:10:33 +0000
Message-ID: <84789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84789
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a backport of #80355
```
Fixes the following error when attempting to build packages using this
compiler:

  <no location info>: error:
      Warning: Couldn't figure out LLVM version!
               Make sure you have installed LLVM 3.9

  <no location info>: error: ghc: could not execute: opt

(cherry picked from commit 31f557c88feb8e6547805727e193881e35f4c495)
```
ZHF: #80379

/cc @peti @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84789
base-commit: f56a3e1aacbf6f64004d1fc6504c7c721647310c
