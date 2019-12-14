From: "dirkx" <dirkx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unable to extract maintainers
Date: Sat, 14 Dec 2019 18:54:06 +0000
Message-ID: <75662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75662
X-GitHub-Login: dirkx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I am unable to extract the mainainers of any package.

E.g `nix-env -q -a coreutils --xml --meta`  gives  `<meta name="maintainers" type="strings"></meta>`.  While  [coreutils.meta.maintainers](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/coreutils/default.nix#L144) contains [ maintainers.eelco ]- which seems [valid](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L2006).

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -q -a XXX --xml --meta` where XXX is any package name
2. check XXX.meta.maintainer

**Expected behavior**

Both to contain the same values.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75662
