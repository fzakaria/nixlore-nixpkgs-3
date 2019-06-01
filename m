From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Regression: /bin/sh shebang in ghc
Date: Sat, 01 Jun 2019 18:25:28 +0000
Message-ID: <62417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62417
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The shebang line for `ghc` is using `/bin/sh` instead of a path from the nix store.

Here is a minimal example, showing the problem appearing between `nixos-19.03` and `nixpkgs-unstable`:
```
$ cat ghc-shebang-line
#!/usr/bin/env bash

export NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/$1.tar.gz
ghc_install=$(nix-build -E 'let pkgs = import <nixpkgs> {}; in pkgs.haskellPackages.ghc' --no-out-link 2> /dev/null)
echo -n "ghc's shebang line is: "
head -1 $ghc_install/bin/ghc

$ ./ghc-shebang-line nixos-19.03
ghc's shebang line is: #!/nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/sh

$ ./ghc-shebang-line nixpkgs-unstable
ghc's shebang line is: #!/bin/sh
```
By using `git bisect`, I landed on https://github.com/NixOS/nixpkgs/pull/56744, and I think the problematic commit is https://github.com/NixOS/nixpkgs/commit/61bc03c. This commit reverts a previous reversal, https://github.com/NixOS/nixpkgs/commit/9c4b11e9. The initial reversal mentions problems with `/bin/sh` shebangs for packages using bootstrap `stdenv`.

cc @matthewbauer @LnL7 who both worked on the pull request and did the various reversals.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62417
