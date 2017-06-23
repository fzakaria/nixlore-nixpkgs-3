From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithHoogle doesn't work correctly anymore
Date: Fri, 23 Jun 2017 10:41:55 +0000
Message-ID: <26787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26787
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that `ghcWithHoogle` is not indexing the specified Haskell packages anymore:
```
$ $(nix-build -E '(import <nixpkgs> {}).haskellPackages.ghcWithHoogle (hsPkgs: with hsPkgs; [ scientific ])')/bin/hoogle search Scientific
No results found
```
The package is also absent from the index page:
```
$ cat result/share/doc/hoogle/index.html | grep -i scientific
```
I'm on a recent `nixos-17.03-small` but on `master` I'm seeing the same result.

@peti do you have an idea what's going on.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26787
