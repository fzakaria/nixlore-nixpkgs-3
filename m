From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.Po4a affects g++
Date: Mon, 06 May 2019 08:29:49 +0000
Message-ID: <61035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61035
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Adding `perlPackages.Po4a` changes which `g++` is used.
I encountered it when trying to write a derivation which requires the `po4a-translate` command. But when I add `perlPackages.Po4a` to the `nativeBuildInputs` the C++ compiler is different and the project won't build anymore.
Can be reproduced in the nix-shell as well.


### Steps to reproduce
```
$ readlink -f $(which g++)
/nix/store/w2px3blinprrzx6wva8x7m0l9l27jzj9-gcc-wrapper-7.4.0/bin/g++
$ nix-shell -p perlPackages.Po4a
$ readlink -f $(which g++)
/nix/store/y60j0zq2j50iaaqjn39i18hkhp277zfy-gcc-wrapper-7.4.0/bin/g++
```


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.7, NixOS, 19.09pre177249.dfd8f84aef1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/store/vw34y7p1zml11w2cdsj4a6afgkj2w4pw-source`

My version of NixOS is equivalent to [this](https://github.com/NixOS/nixpkgs-channels/commit/dfd8f84aef1) tree of nixpkgs-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61035
