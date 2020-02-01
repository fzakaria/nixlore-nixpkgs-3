From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispell: 3.3.02 -> 3.4.00
Date: Sat, 01 Feb 2020 04:14:07 +0000
Message-ID: <64285.c580989312@nixpkgs.nixlore.dev>
In-Reply-To: <64285@nixpkgs.nixlore.dev>
References: <64285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64285#issuecomment-580989312
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I tried mechanically updating the hash to get the new source, I got this build failure:

```
$ nix-build . -A ispell
these derivations will be built:
  /nix/store/mhnm84fz6jyzhlfv9q30pdcawfkscplj-ispell-3.4.00.drv
building '/nix/store/mhnm84fz6jyzhlfv9q30pdcawfkscplj-ispell-3.4.00.drv'...
unpacking sources
unpacking source archive /nix/store/j1diff7c4cd8ngiigyj7xilyj2w6fbny-ispell-3.4.00.tar.gz
source root is ispell-3.4.00
setting SOURCE_DATE_EPOCH to timestamp 1423469114 of file ispell-3.4.00/CHANGESpatching sources
applying patch /nix/store/8awvy1yp8mgc7skd6qxp25lppizanzqn-0007-Use-termios.patch
patching file term.c
Hunk #1 FAILED at 87.
Hunk #2 FAILED at 166.
Hunk #3 succeeded at 198 (offset 8 lines).
Hunk #4 succeeded at 308 (offset 28 lines).
Hunk #5 succeeded at 321 (offset 28 lines).
Hunk #6 succeeded at 338 (offset 28 lines).Hunk #7 FAILED at 389.Hunk #8 FAILED at 410.
Hunk #9 FAILED at 429.
Hunk #10 FAILED at 497.
Hunk #11 FAILED at 543.
Hunk #12 FAILED at 579.
Hunk #13 FAILED at 627.
9 out of 13 hunks FAILED -- saving rejects to file term.c.rej
builder for '/nix/store/mhnm84fz6jyzhlfv9q30pdcawfkscplj-ispell-3.4.00.drv' failed with exit code 1
error: build of '/nix/store/mhnm84fz6jyzhlfv9q30pdcawfkscplj-ispell-3.4.00.drv' failed
```
